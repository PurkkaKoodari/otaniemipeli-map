PPI=367
ZOOM=14

default: tourdeterde.png

both: tourdeterde.png tourdeterde.svg

# remember to also fix bbox in water areas in project.mml (seach for ST_Intersection)

tourdeterde.svg: compiled.xml
	nik4 --ppi $(PPI) --bbox 24.909611 60.155475 24.978447 60.181733 -z $(ZOOM) compiled.xml tourdeterde.svg
	ls -lh tourdeterde.svg

tourdeterde.png: compiled.xml
	nik4 --ppi $(PPI) --bbox 24.909611 60.155475 24.978447 60.181733 -z $(ZOOM) compiled.xml tourdeterde.png
	identify tourdeterde.png

compiled.xml: $(wildcard style/* *.mml *.yml)
	npx carto project.mml -f compiled.xml

psql:
	PGPASSWORD=postgis psql --host=localhost --port=5433 --username=gis
