From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: setting configFile doesn't work
Date: Wed, 06 Dec 2023 20:40:04 +0000
Message-ID: <272532.c1843655941@nixpkgs.nixlore.dev>
In-Reply-To: <272532@nixpkgs.nixlore.dev>
References: <272532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272532#issuecomment-1843655941
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried with `pkgs.writeTextFile` too, it doesn't work. I extended `nixosTests.caddy` with an example (at least I think I did), and it fails.

It's pushed to https://github.com/flokli/nixpkgs/tree/caddy-regression-test, if someone does a PR fixing the issue feel free to cherry-pick it in ;-)
