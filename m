From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sun, 12 Nov 2023 00:34:00 +0000
Message-ID: <265375.c1806958673@nixpkgs.nixlore.dev>
In-Reply-To: <265375@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#issuecomment-1806958673
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nixpkgs manual at least casts `venvShellHook` as something the user uses to install packages quasi-manually in. It's not supposed to interact with source files by itself. I'm not sure if that's a thing anybody does, but it is a distinct use case. I suppose we could make it do so if it finds `setup.py`/`pyproject.toml` rather than dying with an error, but that's increased magic.
