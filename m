From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {uid,nss,socket,resolv}_wrapper: fix meta description & homepage, add changelog
Date: Sun, 31 Mar 2024 19:09:02 +0000
Message-ID: <284567.rc1545787245@nixpkgs.nixlore.dev>
In-Reply-To: <284567.rc1542157586@nixpkgs.nixlore.dev>
References: <284567@nixpkgs.nixlore.dev> <284567.rc1542157586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284567#discussion_r1545787245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/uid_wrapper/default.nix b/pkgs/development/libraries/uid_wrapper/default.nix
> @@ -12,9 +12,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = with lib; {
> -    description = "A wrapper for the user, group and hosts NSS API";
> +    description = "A testing tool to fake privilege separation";
>      homepage = "https://git.samba.org/?p=uid_wrapper.git;a=summary;";
>      license = licenses.bsd3;
>      platforms = platforms.all;
> +    changelog = "https://git.samba.org/?p=uid_wrapper.git;a=blob;f=CHANGELOG;hb=HEAD";

I didn't wrote this out explicit but I think all the other meta.changelog changes should get the same change.
