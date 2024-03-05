From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr: symlink jar instead of copying
Date: Tue, 05 Mar 2024 15:25:59 +0000
Message-ID: <293178.c1979029381@nixpkgs.nixlore.dev>
In-Reply-To: <293178@nixpkgs.nixlore.dev>
References: <293178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293178#issuecomment-1979029381
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 293178` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist

  9 packages failed to build:

- mysql-workbench
- python312Packages.hydra-core
- python312Packages.hydra-core.dist
- python312Packages.nocturne
- python312Packages.nocturne.dist
- python312Packages.omegaconf
- python312Packages.omegaconf.dist
- python312Packages.qiling
- python312Packages.qiling.dist

  46 packages built:

- antlr (antlr4 ,antlr4_13)
- antlr4_10
- antlr4_11
- antlr4_12
- antlr4_8
- antlr4_9
- dvc (python311Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python311Packages.dvc.dist)
- python311Packages.detectron2
- python311Packages.detectron2.dist
- python311Packages.dvc-gdrive
- python311Packages.dvc-gdrive.dist
- python311Packages.dvc-hdfs
- python311Packages.dvc-hdfs.dist
- python311Packages.dvclive
- python311Packages.dvclive.dist
- python311Packages.effdet
- python311Packages.effdet.dist
- python311Packages.explorerscript
- python311Packages.explorerscript.dist
- python311Packages.hydra-core
- python311Packages.hydra-core.dist
- python311Packages.nocturne
- python311Packages.nocturne.dist
- python311Packages.omegaconf
- python311Packages.omegaconf.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.python-fx
- python311Packages.python-fx.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.skytemple-dtef
- python311Packages.skytemple-dtef.dist
- python311Packages.skytemple-files
- python311Packages.skytemple-files.dist
- python311Packages.skytemple-ssb-debugger
- python311Packages.skytemple-ssb-debugger.dist
- python312Packages.python-fx
- python312Packages.python-fx.dist
- skytemple
- skytemple.dist
- surelog
- yosys-synlig
