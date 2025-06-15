From: "auipga" <auipga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorcode: fails to start bundled chromadb
Date: Sun, 15 Jun 2025 13:20:48 +0000
Message-ID: <415770.c2973838519@nixpkgs.nixlore.dev>
In-Reply-To: <415770@nixpkgs.nixlore.dev>
References: <415770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415770#issuecomment-2973838519
X-GitHub-Login: auipga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I run into https://github.com/Davidyz/VectorCode/issues/164

Temporary solution is to downgrade (before it gets dropped https://github.com/NixOS/nixpkgs/pull/416834)
`services.chromadb.package = pkgs.python3Packages.chromadb_0;`
