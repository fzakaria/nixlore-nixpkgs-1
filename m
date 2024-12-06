From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cot: fixes for python312
Date: Fri, 06 Dec 2024 15:06:21 +0000
Message-ID: <362256.c2523451052@nixpkgs.nixlore.dev>
In-Reply-To: <362256@nixpkgs.nixlore.dev>
References: <362256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362256#issuecomment-2523451052
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can simply delete versioneer.py and use the packaged version. See `pkgs/development/python-modules/sphinx-material/default.nix` for an example.
