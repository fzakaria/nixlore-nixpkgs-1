From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Wed, 18 Jun 2025 20:12:38 +0000
Message-ID: <417475.rc2155414967@nixpkgs.nixlore.dev>
In-Reply-To: <417475.patch.1f1b9885e7df@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev> <417475.patch.1f1b9885e7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#discussion_r2155414967
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
> @@ -29,23 +32,54 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      gtk2
>      gtk3
> +    gtk4
>    ];

Not sure wether we (nixpkgs) should still support gtk2. Don't know what specific issue/pr @johnrtitor meant with this but [there has been efforts to reduce gtk2 usage](https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2070508852)
