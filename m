From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: komikku
Date: Mon, 15 Jan 2024 23:04:40 +0000
Message-ID: <281198.c1892855694@nixpkgs.nixlore.dev>
In-Reply-To: <281198@nixpkgs.nixlore.dev>
References: <281198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281198#issuecomment-1892855694
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The protobuf package seems to fail to build on the latest nixpkgs master revision.

Is it? Nix flake sometimes caches the downloads, you need to pass a `--refresh` for it to work. `nix build nixpkgs#komikku --refresh`
