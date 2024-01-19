From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove `pkgs.stdenv` from `storeContents` to minify docker-container.nix.
Date: Fri, 19 Jan 2024 02:07:26 +0000
Message-ID: <279730.c1899525932@nixpkgs.nixlore.dev>
In-Reply-To: <279730@nixpkgs.nixlore.dev>
References: <279730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279730#issuecomment-1899525932
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Size of `pkgs.stdenv` is around ~ 300M, depens on shared drvs.
