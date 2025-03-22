From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.tensorboard: 2.18.0 -> 2.19.0
Date: Sat, 22 Mar 2025 00:28:31 +0000
Message-ID: <389472.c2744721006@nixpkgs.nixlore.dev>
In-Reply-To: <389472@nixpkgs.nixlore.dev>
References: <389472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389472#issuecomment-2744721006
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh eval is failing, we might want to leave the two (despite should be optional) plugins there, there's some very intricate dance in `pkgs/top-level/python-packages.nix` to keep them compatible with tensorflow or something.
