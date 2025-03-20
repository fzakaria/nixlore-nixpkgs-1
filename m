From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lix_2_92: init at 2.92.0
Date: Thu, 20 Mar 2025 20:54:32 +0000
Message-ID: <375030.rc2006440290@nixpkgs.nixlore.dev>
In-Reply-To: <375030.patch.4946d8dcea07@nixpkgs.nixlore.dev>
References: <375030@nixpkgs.nixlore.dev> <375030.patch.4946d8dcea07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375030#discussion_r2006440290
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
> @@ -31,12 +32,29 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # Pending editline new release:
> +    #   https://github.com/troglobit/editline/pull/70
> +    (fetchpatch {
> +      name = "alt-left-and-alt-right.patch";
> +      url = "https://github.com/troglobit/editline/commit/fb4d7268de024ed31ad2417f533cc0cbc2cd9b29.patch";
> +      hash = "sha256-MDFe24lRDXKxEchACQXvC+Sw4sG0wpzBYdfe6UHa+iY=";
> +    })

Done in #391426
