From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 15:09:13 +0000
Message-ID: <330917.c2265613077@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2265613077
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/215f790d4be7cd355648234523094941a3e6da49/pkgs/top-level/linux-kernels.nix#L64-L66

Granted, this isn't exactly a vendor kernel, but the principle of not having Nixpkgs full of forks of the same thing applies.  This is better suited to an overlay or flake.
