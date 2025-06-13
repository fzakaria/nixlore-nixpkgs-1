From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: nixos/lsq
Date: Fri, 13 Jun 2025 15:28:01 +0000
Message-ID: <416439.c2970749662@nixpkgs.nixlore.dev>
In-Reply-To: <416439@nixpkgs.nixlore.dev>
References: <416439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416439#issuecomment-2970749662
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lsq` is not something that should be a nixos module.
I assume this is a normal package request.

Package requests are no longer encouraged to be opened (this is why there's no issue template).
If you yourself wish to have this package and are willing to maintain it, please try to package it yourself first.
It's much better that someone who actually uses the package maintains it.
(I don't really even use logseq myself)

If you try to package it and get stuck, feel free to ping me and I can help.
I recommend looking at https://nixos.org/manual/nixpkgs/stable/#ssec-language-go for how to package go-based packages.
