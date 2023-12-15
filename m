From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Fri, 15 Dec 2023 00:12:17 +0000
Message-ID: <272395.c1857050220@nixpkgs.nixlore.dev>
In-Reply-To: <272395@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#issuecomment-1857050220
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! Greatly appreciated as I don't really consider myself a Rust expert :heart:

I addressed all the comments, let me know if it looks good to you!

> I haven't had a chance to run the code or tests myself, which is the only reason I'm not signing off as-is.

Can confirm that the tests pass, at least on `x86_64-linux` (CI will take care of the rest). Note that if you want to run them yourself you can either `nix-build -A tests.nixpkgs-check-by-name`, or see the [development section](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test/nixpkgs-check-by-name#development).
