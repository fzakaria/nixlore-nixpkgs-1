From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace all pytest-cov patching outside of pythonPackages with pytest-cov-stub
Date: Tue, 27 Aug 2024 15:25:46 +0000
Message-ID: <336777.c2312873379@nixpkgs.nixlore.dev>
In-Reply-To: <336777@nixpkgs.nixlore.dev>
References: <336777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336777#issuecomment-2312873379
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336777` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- ansible-later
- ansible-later.dist
- dep-scan
- dep-scan.dist
- makejinja
- makejinja.dist
- marge-bot
- marge-bot.dist
- snapcraft
- snapcraft.dist
- telepresence
- telepresence.dist

  44 packages built:

- authentik
- autosuspend
- autosuspend.dist
- cmake-lint
- cmake-lint.dist
- codespell
- codespell.dist
- esphome
- esphome.dist
- gato
- gato.dist
- git-archive-all
- git-archive-all.dist
- git-pw
- git-pw.dist
- gpodder
- home-assistant-custom-components.govee-lan
- home-assistant-custom-components.mass
- ioc-scan
- ioc-scan.dist
- kb
- kb.dist
- kube-hunter
- kube-hunter.dist
- paperless-ngx
- pretalx
- pretalx.dist
- pretalx.static
- protonvpn-gui
- protonvpn-gui.dist
- refurb
- refurb.dist
- sshuttle
- sshuttle.dist
- sublime-music
- sublime-music.dist
- troubadix
- troubadix.dist
- trustymail
- trustymail.dist
- wapiti
- wapiti.dist
- zfs-replicate
- zfs-replicate.dist

marge-bot:
```
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --flake8 --pylint
  inifile: /build/source/setup.cfg
  rootdir: /build/source
```
snapcraft:
```
Executing pytestCheckPhase
ERROR: Missing required plugins: pytest-cov>=4.0
```
the rest also fail on hydra
