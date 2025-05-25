From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cynthion: 0.1.8 -> 0.2.0
Date: Sun, 25 May 2025 09:31:03 +0000
Message-ID: <409309.r2866781464@nixpkgs.nixlore.dev>
In-Reply-To: <409309@nixpkgs.nixlore.dev>
References: <409309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409309#pullrequestreview-2866781464
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Right. The nix changes look fine.
Upstream changes look a bit *weird* - of course you won't get errors if you are [guarding all the calls behind try/except](https://github.com/greatscottgadgets/luna-soc/compare/0.3.1...0.3.2#diff-b0c4560023b16faf4a974a04481806dd7d16cc9d8487e4e23c56d8070a23c576), but is it actually any *useful* then?

I am not the maintainer of this package, you are. I don't do much SOC design beyond that one lecture in uni, and i certainly didn't do anything usb-related. So whether this makes sense is for you to decide. Just wanted to point out upstream might not actually know what they are doing here....

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
