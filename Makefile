FILE = booktemplate

all: pdf

pdf: $(FILE).tex
	latexmk -pdf -interaction=nonstopmode $(FILE).tex

watch: $(FILE).tex
	latexmk -pdf -pvc -interaction=nonstopmode $(FILE).tex

clean:
	latexmk -c $(FILE).tex
