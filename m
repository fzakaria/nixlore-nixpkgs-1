From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bear fails with erro
Date: Thu, 14 Mar 2024 18:05:08 +0000
Message-ID: <275145.c1998039896@nixpkgs.nixlore.dev>
In-Reply-To: <275145@nixpkgs.nixlore.dev>
References: <275145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275145#issuecomment-1998039896
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it's a mismatch between the glibc in nix-23.11 and nixos-unstable/master. If I rebuild my own config with `nixos-unstable` then `nix run nixpkgs#bear -- make`, compile_commands are generated and I get no errors.
