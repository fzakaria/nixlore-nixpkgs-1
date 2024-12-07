From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-aoc: init at 0.3.8
Date: Sat, 07 Dec 2024 22:11:43 +0000
Message-ID: <362859.rc1874571890@nixpkgs.nixlore.dev>
In-Reply-To: <362859.patch.e07423c1c28c@nixpkgs.nixlore.dev>
References: <362859@nixpkgs.nixlore.dev> <362859.patch.e07423c1c28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362859#discussion_r1874571890
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-aoc/package.nix b/pkgs/by-name/ca/cargo-aoc/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-aoc";
> +  version = "0.3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "gobanos";
> +    repo = "cargo-aoc";
> +    rev = version;

```suggestion
    tag = version;
```
Nitpick. See https://github.com/NixOS/nixpkgs/pull/355973
