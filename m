From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: 9.1.10 -> 9.1.21
Date: Fri, 22 Dec 2023 07:44:16 +0000
Message-ID: <275917.rc1434805867@nixpkgs.nixlore.dev>
In-Reply-To: <275917.patch.72fd4031ef4b@nixpkgs.nixlore.dev>
References: <275917@nixpkgs.nixlore.dev> <275917.patch.72fd4031ef4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275917#discussion_r1434805867
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation {
>      owner = "SWI-Prolog";
>      repo = "swipl-devel";
>      rev = "V${version}";
> -    sha256 = "sha256-hr9cI0Ww6RfZs99iM1hFVw4sOYZFZWr8Vzv6dognCTQ=";
> +    sha256 = "sha256-c4OSntnwIzo6lGhpyNVtNM4el5FGrn8kcz8WkDRfQhU=";

```suggestion
    hash = "sha256-c4OSntnwIzo6lGhpyNVtNM4el5FGrn8kcz8WkDRfQhU=";
```
