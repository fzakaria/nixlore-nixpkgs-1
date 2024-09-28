From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Sat, 28 Sep 2024 15:59:32 +0000
Message-ID: <345071.rc1779664597@nixpkgs.nixlore.dev>
In-Reply-To: <345071.patch.75db040a5553@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.patch.75db040a5553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1779664597
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
> @@ -36,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      makeWrapper
>      autoPatchelfHook
> +    zenity

Why is this necessary?

I highly doubt it needs to create a zenity dialog during the build.
