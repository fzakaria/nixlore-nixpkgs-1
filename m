From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocode: remove
Date: Sat, 06 Jan 2024 14:14:30 +0000
Message-ID: <276887.c1879699290@nixpkgs.nixlore.dev>
In-Reply-To: <276887@nixpkgs.nixlore.dev>
References: <276887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276887#issuecomment-1879699290
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like there is still usage of this in tree:
- pkgs/development/tools/misc/ycmd/default.nix
- pkgs/applications/editors/vim/plugins/overrides.nix
