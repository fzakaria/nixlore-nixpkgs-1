From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musescore: set meta.platforms, fix typo
Date: Mon, 01 Apr 2024 16:23:06 +0000
Message-ID: <300553.c2030091213@nixpkgs.nixlore.dev>
In-Reply-To: <300553@nixpkgs.nixlore.dev>
References: <300553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300553#issuecomment-2030091213
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `meta.platforms` is required for the package to be built on Hydra on platforms other than x86_64-linux. This also helps to avoid misleading info here: https://search.nixos.org/packages?channel=unstable&show=musescore&from=0&size=50&sort=relevance&type=packages&query=musescore
