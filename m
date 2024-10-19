From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monetdb: 11.49.11 -> 11.51.3
Date: Sat, 19 Oct 2024 06:08:16 +0000
Message-ID: <348842.r2379233991@nixpkgs.nixlore.dev>
In-Reply-To: <348842@nixpkgs.nixlore.dev>
References: <348842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348842#pullrequestreview-2379233991
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.
I checked the SHA256SUM from the monetdb mainteners with `gpg --verify` and `nix hash to-sri --type sha256 $(cat SHA256SUM | rg tar.bz2 | head -n1 | cut -f1 -d' ')`

Reviewed-by: StillerHarpo <StillerHarpo@users.noreply.github.com>
