From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_23: 1.23.3 -> 1.23.4
Date: Wed, 04 Dec 2024 15:56:34 +0000
Message-ID: <361606.rc1869842540@nixpkgs.nixlore.dev>
In-Reply-To: <361606.patch.88187b411757@nixpkgs.nixlore.dev>
References: <361606@nixpkgs.nixlore.dev> <361606.patch.88187b411757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361606#discussion_r1869842540
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.23.nix b/pkgs/development/compilers/go/1.23.nix
> @@ -177,7 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = with lib; {
> -    changelog = "https://go.dev/doc/devel/release#go${lib.versions.majorMinor finalAttrs.version}";
> +    changelog = "https://go.dev/doc/devel/release#go${finalAttrs.version}";

I like this change but it shouldn't be in the update commit. Can you please move it into its own commit? Thanks!
