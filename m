From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasper: 4.1.0 -> 4.1.2
Date: Sun, 21 Jan 2024 00:23:44 +0000
Message-ID: <282152.rc1460695167@nixpkgs.nixlore.dev>
In-Reply-To: <282152.rc1460693390@nixpkgs.nixlore.dev>
References: <282152@nixpkgs.nixlore.dev> <282152.rc1460693390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282152#discussion_r1460695167
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jasper/package.nix b/pkgs/by-name/ja/jasper/package.nix
> @@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
>    # Since "build" already exists and is populated, cmake tries to use it,
>    # throwing uncomprehensible error messages...
>    cmakeBuildDir = "build-directory";
> +  cmakeFlags = [
> +    "-DALLOW_IN_SOURCE_BUILD=YES"

Hmm. That's new.
