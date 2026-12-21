CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3418-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3418 demo
grafico:
	./bin/ara3418 grafico assets/grafico.svg
serve:
	./bin/ara3418 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3418 demo
	./bin/ara3418 grafico /tmp/ara3418-grafico.svg
	diff assets/grafico.svg /tmp/ara3418-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3418-bin
clean:
	rm -f bin/ara3418-bin
