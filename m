From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.kaleido: init at 0.2.1
Date: Thu, 05 Sep 2024 15:33:34 +0000
Message-ID: <339136.c2332038305@nixpkgs.nixlore.dev>
In-Reply-To: <339136@nixpkgs.nixlore.dev>
References: <339136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339136#issuecomment-2332038305
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 339136` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist
- python311Packages.pymatgen
- python311Packages.pymatgen.dist
- python311Packages.sumo
- python311Packages.sumo.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist

  2 packages failed to build:

- theharvester
- theharvester.dist

  120 packages built:

- apkleaks
- apkleaks.dist
- checkov
- checkov.dist
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- deeptools
- deeptools.dist
- hp2p
- jadx
- python311Packages.ax-platform
- python311Packages.ax-platform.dist
- python311Packages.catboost
- python311Packages.catboost.dist
- python311Packages.chart-studio
- python311Packages.chart-studio.dist
- python311Packages.compressai
- python311Packages.compressai.dist
- python311Packages.cufflinks
- python311Packages.cufflinks.dist
- python311Packages.dash
- python311Packages.dash-bootstrap-components
- python311Packages.dash-bootstrap-components.dist
- python311Packages.dash.dist
- python311Packages.experiment-utilities
- python311Packages.experiment-utilities.dist
- python311Packages.explorerscript
- python311Packages.explorerscript.dist
- python311Packages.igraph
- python311Packages.igraph.dist
- python311Packages.kaleido
- python311Packages.kaleido.dist
- python311Packages.kmapper
- python311Packages.kmapper.dist
- python311Packages.leidenalg
- python311Packages.leidenalg.dist
- python311Packages.meshtastic
- python311Packages.meshtastic.dist
- python311Packages.optuna
- python311Packages.optuna.dist
- python311Packages.orange3
- python311Packages.orange3.dist
- python311Packages.plotly
- python311Packages.plotly.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pyannote-pipeline
- python311Packages.pyannote-pipeline.dist
- python311Packages.reflex
- python311Packages.reflex.dist
- python311Packages.scikit-tda
- python311Packages.scikit-tda.dist
- python311Packages.skytemple-dtef
- python311Packages.skytemple-dtef.dist
- python311Packages.skytemple-files
- python311Packages.skytemple-files.dist
- python311Packages.skytemple-ssb-debugger
- python311Packages.skytemple-ssb-debugger.dist
- python311Packages.synergy
- python311Packages.synergy.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.catboost
- python312Packages.catboost.dist
- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.cufflinks
- python312Packages.cufflinks.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.kaleido
- python312Packages.kaleido.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.orange3
- python312Packages.orange3.dist
- python312Packages.plotly
- python312Packages.plotly.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.reflex
- python312Packages.reflex.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python312Packages.synergy
- python312Packages.synergy.dist
- quark-engine
- quark-engine.dist
- skytemple
- skytemple.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

`aiomultiprocess` failed to build, causing `theharvester` to fail. It's also failing on master. See my fix here: https://github.com/NixOS/nixpkgs/pull/339823
