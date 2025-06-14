From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] undmg-hdiutil: init
Date: Sat, 14 Jun 2025 15:39:17 +0000
Message-ID: <416666.rc2147005252@nixpkgs.nixlore.dev>
In-Reply-To: <416666.rc2146978506@nixpkgs.nixlore.dev>
References: <416666@nixpkgs.nixlore.dev> <416666.rc2146978506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416666#discussion_r2147005252
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -30,24 +29,5 @@ stdenv.mkDerivation {
>    # LM Studio ships Scripts inside the App Bundle, which may be messed up by standard fixups
>    dontFixup = true;
>  
> -  # undmg doesn't support APFS and 7zz does break the xattr. Took that approach from https://github.com/NixOS/nixpkgs/blob/a3c6ed7ad2649c1a55ffd94f7747e3176053b833/pkgs/by-name/in/insomnia/package.nix#L52

I think @Prince213 meant https://github.com/NixOS/nixpkgs/pull/372738#issuecomment-2584758503, although that doesn't really justify switching to hdiutil in `airbuddy`, `aldente`, or `wechat` in #416709.
