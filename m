From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 28 Dec 2024 02:01:46 +0000
Message-ID: <368017.rc1898775236@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1898290673@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1898290673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1898775236
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  vulkan-loader,
> +  xorg,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "opengamepadui";
> +  version = "0.35.1";
> +  withDebug = false;

I don't see discussion about this anywhere. Besides, if *that's* the issue, then a lot of things in Nixpkgs would be royally screwed. (See, for example, ffmpeg.) AFAICT the current standard is still to use a lambda parameter.
