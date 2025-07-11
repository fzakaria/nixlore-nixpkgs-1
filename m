From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{plotly,chart-studio}: fixes
Date: Fri, 11 Jul 2025 23:01:16 +0000
Message-ID: <421308.c3064153291@nixpkgs.nixlore.dev>
In-Reply-To: <421308@nixpkgs.nixlore.dev>
References: <421308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421308#issuecomment-3064153291
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421308`
Commit: `40a534d45b18a1878df279300a7eda71ed7e978b`

---
### `aarch64-darwin`

  :fast_forward: 38 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python312Packages.catboost
- python312Packages.catboost.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.orange3
- python312Packages.orange3.dist
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python313Packages.catboost
- python313Packages.catboost.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.orange3
- python313Packages.orange3.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist

  :x: 7 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist

  :white_check_mark: 344 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- beets
- beets-unstable
- beets-unstable.dist
- beets-unstable.doc
- beets-unstable.man
- beets.dist
- beets.doc
- beets.man
- checkov
- checkov.dist
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- deeptools
- deeptools.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- multiqc
- multiqc.dist
- pianotrans
- pianotrans.dist
- prowler
- prowler.dist
- python312Packages.atopile
- python312Packages.atopile.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash-bootstrap-templates
- python312Packages.dash-bootstrap-templates.dist
- python312Packages.dash.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.itables
- python312Packages.itables.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-program-openai.dist
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-question-gen-openai.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.neurokit2
- python312Packages.neurokit2.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.plotly
- python312Packages.plotly.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-agent-openai
- python313Packages.llama-index-agent-openai.dist
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-program-openai
- python313Packages.llama-index-program-openai.dist
- python313Packages.llama-index-question-gen-openai
- python313Packages.llama-index-question-gen-openai.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- quark-engine
- quark-engine.dist
- theharvester
- theharvester.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-darwin`

jadx
<pre>2025-07-11T22:50:35.900+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=ab9a4733-4379-4a15-af97-6049c8b4ec41,javaHome=/nix/store/grk18frmkshz2ic1r2n0sd7mwscgz8hp-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.NJc294Rlws/daemon,pid=43409,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.abOM2zje5Z/keystore,-Djavax.net.ssl.trustStorePassword=XXMRNVIKISGVW7VQ,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-07-11T22:50:35.901+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [d276957f-f31c-4470-a3ed-bc7caea9e7fe port:61121, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=ab9a4733-4379-4a15-af97-6049c8b4ec41,javaHome=/nix/store/grk18frmkshz2ic1r2n0sd7mwscgz8hp-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.NJc294Rlws/daemon,pid=43409,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.abOM2zje5Z/keystore,-Djavax.net.ssl.trustStorePassword=XXMRNVIKISGVW7VQ,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-07-11T22:50:35.904+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-11T22:50:35.905+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-11T22:50:35.906+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-11T22:50:35.906+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-11T22:50:35.907+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-11T22:50:35.908+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-11T22:50:35.908+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-07-11T22:50:35.908+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-07-11T22:50:35.911+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-07-11T22:50:35.912+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-07-11T22:50:35.912+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>

python312Packages.optuna-dashboard
<pre>configfile: pyproject.toml
plugins: jaxtyping-0.3.2, hypothesis-6.131.17, typeguard-4.4.2
collecting ...
collecting 0 items
collecting 127 items
collected 221 items

python_tests/artifact/test_backend.py .................                  [  7%]
python_tests/artifact/test_backoff.py ..                                 [  8%]
python_tests/artifact/test_boto3.py ...                                  [  9%]
python_tests/artifact/test_file_system.py ..                             [ 10%]
python_tests/artifact/test_optuna_compatibility.py ..                    [ 11%]
python_tests/artifact/test_prefix.py ..                                  [ 12%]
python_tests/preferential/samplers/test_gp.py ..                         [ 13%]
python_tests/preferential/test_samplers.py .Fatal Python error: Segmentation fault

Thread 0x00000001f2d79f00 (most recent call first):
  File Fatal Python error: Segmentation fault

"/nix/store/brw0knlmj41cxn822agj7mvlsl1m4va7-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/distributions/multivariate_normal.py"/nix/store/0znljckc2qhpsjs033wjc07xzqiysp3g-pytest-check-hook/nix-support/setup-hook: line 23: 44853 Segmentation fault: 11  /nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.optuna-dashboard
<pre>plugins: jaxtyping-0.3.2, hypothesis-6.131.17, typeguard-4.4.2
collecting ...
collecting 0 items
collecting 26 items
collecting 127 items
collected 221 items

python_tests/artifact/test_backend.py .................                  [  7%]
python_tests/artifact/test_backoff.py ..                                 [  8%]
python_tests/artifact/test_boto3.py ...                                  [  9%]
python_tests/artifact/test_file_system.py ..                             [ 10%]
python_tests/artifact/test_optuna_compatibility.py ..                    [ 11%]
python_tests/artifact/test_prefix.py ..                                  [ 12%]
python_tests/preferential/samplers/test_gp.py ..                         [ 13%]
python_tests/preferential/test_samplers.py .Fatal Python error: Segmentation fault

Thread 0x00000001f2d79f00 (most recent call first):
  File "/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/distributions/multivariate_normal.py", line 187Fatal Python error: Segmentation fault

 in /nix/store/w2k4627hj4xfsz1kwh3bxblv425yw726-pytest-check-hook/nix-support/setup-hook: line 23: 44887 Segmentation fault: 11  /nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/bin/python3.13 "${flagsArray[@]}"</pre>
