.PHONY: all clean pdf
.DELETE_ON_ERROR:

SRC ?= resume.tex
FILENAME ?= $(basename $(SRC))
FINAL_NAME ?= $(FILENAME)
OUTPUT_DIR = output
OUTPUT_PDF = $(OUTPUT_DIR)/$(FINAL_NAME).pdf

LATEX = pdflatex
LATEX_FLAGS = -interaction=nonstopmode -halt-on-error -file-line-error \
	-jobname=$(FINAL_NAME) -output-directory=$(OUTPUT_DIR)

all: $(OUTPUT_PDF)

$(OUTPUT_PDF): $(SRC) $(wildcard secrets.tex)
	@mkdir -p $(OUTPUT_DIR)
	$(LATEX) $(LATEX_FLAGS) $(SRC)
	$(LATEX) $(LATEX_FLAGS) $(SRC)

pdf: all

clean:
	rm -f $(OUTPUT_DIR)/*.aux $(OUTPUT_DIR)/*.log $(OUTPUT_DIR)/*.out
