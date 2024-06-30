From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: 26.1.3 -> 26.1.9
Date: Sun, 30 Jun 2024 21:10:08 +0000
Message-ID: <320861.rc1660309088@nixpkgs.nixlore.dev>
In-Reply-To: <320861.patch.1f767392ddab@nixpkgs.nixlore.dev>
References: <320861@nixpkgs.nixlore.dev> <320861.patch.1f767392ddab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320861#discussion_r1660309088
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itch/package.nix b/pkgs/by-name/it/itch/package.nix
> @@ -1,95 +1,110 @@
> [...]
> -
> -  icons = let sparseCheckout = "/release/images/itch-icons"; in
> -    fetchFromGitHub {
> +    icons =
> +      let
> +        sparseCheckout = "/release/images/itch-icons";
> +      in
> +      fetchFromGitHub {

Do these `let .. in` usages are so needed that they worth the indentation price that `nixfmt` forces you to pay?
