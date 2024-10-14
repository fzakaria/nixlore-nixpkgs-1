From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove qt5.mkDerivation usage (trivial cases)
Date: Mon, 14 Oct 2024 17:23:03 +0000
Message-ID: <348577.c2411839476@nixpkgs.nixlore.dev>
In-Reply-To: <348577@nixpkgs.nixlore.dev>
References: <348577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348577#issuecomment-2411839476
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All packages built with `NIXPKGS_ALLOW_UNFREE=1 nix-build -A qdirstat -A oscar -A neovim-qt -A kgeotag -A synology-drive-client -A x2goclient`.
