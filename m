From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove with lib from meta
Date: Wed, 29 Oct 2025 12:40:31 +0000
Message-ID: <371862.c3461310417@nixpkgs.nixlore.dev>
In-Reply-To: <371862@nixpkgs.nixlore.dev>
References: <371862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371862#issuecomment-3461310417
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my honest opinion I don't find this something worth nit-picking over. The common complaint against using `with` is that it makes attribute use ambiguous for static analysis, and that's a very good argument when we consider using it in a global level (such as `with lib;` as the top of a nix file). I am in full agreement that we should NOT accept such a thing, but `meta` is a small attribute set block that does not cause any large issues.

I know this point can get lost due to so many issues getting duplicate about this topic, but this is not a nit-pick. https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242
