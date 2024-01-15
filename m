From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.3.5 -> 1.4.1
Date: Mon, 15 Jan 2024 21:14:15 +0000
Message-ID: <281216.rc1452746926@nixpkgs.nixlore.dev>
In-Reply-To: <281216.patch.f320925fc031@nixpkgs.nixlore.dev>
References: <281216@nixpkgs.nixlore.dev> <281216.patch.f320925fc031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281216#discussion_r1452746926
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -69,7 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
>    checkFlags = [ "BCACHEFS_TEST_USE_VALGRIND=no" ];
>  
>    makeFlags = [
> -    "PREFIX=${placeholder "out"}"
> +    "DESTDIR=${placeholder "out"}"
> +    "PREFIX="

What's the deal with this change?
