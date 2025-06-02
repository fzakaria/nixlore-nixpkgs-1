From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtheora: fix ARM build
Date: Mon, 02 Jun 2025 19:44:57 +0000
Message-ID: <413319.rc2122014960@nixpkgs.nixlore.dev>
In-Reply-To: <413319.rc2122008559@nixpkgs.nixlore.dev>
References: <413319@nixpkgs.nixlore.dev> <413319.rc2122008559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413319#discussion_r2122014960
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtheora/package.nix b/pkgs/by-name/li/libtheora/package.nix
> @@ -53,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    changelog = "https://gitlab.xiph.org/xiph/theora/-/releases/v${finalAttrs.version}";
> +    changelog = "https://gitlab.xiph.org/xiph/theora/-/releases/${finalAttrs.src.tag}";

Reverted that part of the commit.
