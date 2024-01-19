From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.containers: 3.12 -> 3.13.1
Date: Fri, 19 Jan 2024 04:16:01 +0000
Message-ID: <273279.rc1458319558@nixpkgs.nixlore.dev>
In-Reply-To: <273279.patch.7aecbfc58168@nixpkgs.nixlore.dev>
References: <273279@nixpkgs.nixlore.dev> <273279.patch.7aecbfc58168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273279#discussion_r1458319558
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/containers/default.nix b/pkgs/development/ocaml-modules/containers/default.nix
> @@ -5,14 +5,14 @@
>  }:
>  
>  buildDunePackage rec {
> -  version = "3.12";
> +  version = "3.13.1";
>    pname = "containers";
>  
>    src = fetchFromGitHub {

```suggestion
  pname = "containers";

  minimalOCamlVersion = "4.08";

  src = fetchFromGitHub {
```
