From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: making sure coq master and 9.0 compile
Date: Wed, 11 Dec 2024 07:56:05 +0000
Message-ID: <363757.c2534442471@nixpkgs.nixlore.dev>
In-Reply-To: <363757@nixpkgs.nixlore.dev>
References: <363757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363757#issuecomment-2534442471
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks Cyril for working on this! Regarding the coqtop failure, did you try wrapping the binary (like, e.g., `rtop`): https://github.com/NixOS/nixpkgs/blob/b3438737b45049d9968e8ad510fb1d188d6b13b7/pkgs/development/compilers/reason/rtop.nix#L23-L28
