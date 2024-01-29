From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxclocker: 1.4.0 -> 1.5.0
Date: Mon, 29 Jan 2024 05:35:53 +0000
Message-ID: <284535.rc1469096374@nixpkgs.nixlore.dev>
In-Reply-To: <284535.patch.284ed7b9144f@nixpkgs.nixlore.dev>
References: <284535@nixpkgs.nixlore.dev> <284535.patch.284ed7b9144f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284535#discussion_r1469096374
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuxclocker/default.nix b/pkgs/applications/misc/tuxclocker/default.nix
> @@ -16,14 +17,14 @@
> [...]
> -  version = "1.4.0";
> +  version = "1.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "Lurkki14";
>      repo = "tuxclocker";
>      fetchSubmodules = true;
>      rev = "${finalAttrs.version}";

```suggestion
    rev = finalAttrs.version;
```
