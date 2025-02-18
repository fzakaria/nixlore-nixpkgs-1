From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_conda_4.11.0_=E2=86=92_py312=5F24.11.1-0?=
Date: Tue, 18 Feb 2025 14:12:45 +0000
Message-ID: <374495.c2665835674@nixpkgs.nixlore.dev>
In-Reply-To: <374495@nixpkgs.nixlore.dev>
References: <374495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374495#issuecomment-2665835674
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can it be made so that the `conda-install` command doesn't need to be run separately after installation, but rather its effects be committed during installation?

It automatically runs at the first time `conda-shell` is started.

https://github.com/NixOS/nixpkgs/blob/c618e28f70257593de75a7044438efc1c1fc0791/pkgs/by-name/co/conda/package.nix#L81-L83
