From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gebaar-libinput: fix build with gcc 11+
Date: Mon, 11 Dec 2023 10:43:29 +0000
Message-ID: <273452.rc1422282809@nixpkgs.nixlore.dev>
In-Reply-To: <273452.patch.7a32e1f80797@nixpkgs.nixlore.dev>
References: <273452@nixpkgs.nixlore.dev> <273452.patch.7a32e1f80797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273452#discussion_r1422282809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/gebaar-libinput/default.nix b/pkgs/tools/inputmethods/gebaar-libinput/default.nix
> @@ -12,6 +12,13 @@ stdenv.mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # fix build with gcc11+
    (fetchpatch {
```
