From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.facenet-pytorch: init at 2.5.3
Date: Wed, 27 Dec 2023 18:54:21 +0000
Message-ID: <277143.c1870551139@nixpkgs.nixlore.dev>
In-Reply-To: <277143@nixpkgs.nixlore.dev>
References: <277143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277143#issuecomment-1870551139
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and it builds:
```bash
nix \
build \
--no-link \
--print-build-logs \
--print-out-paths \
github:lucasew/nixpkgs/python/facenet-pytorch#python3Packages.facenet-pytorch

nix \
build \
--no-link \
--print-build-logs \
--print-out-paths \
--rebuild \
github:lucasew/nixpkgs/python/facenet-pytorch#python3Packages.facenet-pytorch
```
