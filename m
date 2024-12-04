From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_22: 1.22.9 -> 1.22.10
Date: Wed, 04 Dec 2024 15:55:36 +0000
Message-ID: <361605.rc1869840934@nixpkgs.nixlore.dev>
In-Reply-To: <361605.patch.abcbf25970b0@nixpkgs.nixlore.dev>
References: <361605@nixpkgs.nixlore.dev> <361605.patch.abcbf25970b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361605#discussion_r1869840934
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.22.nix b/pkgs/development/compilers/go/1.22.nix
> @@ -179,7 +179,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = with lib; {
> -    changelog = "https://go.dev/doc/devel/release#go${lib.versions.majorMinor finalAttrs.version}";
> +    changelog = "https://go.dev/doc/devel/release#go${finalAttrs.version}";

I like this change but it shouldn't be in the update commit. Can you please move it into its own commit? Thanks!
