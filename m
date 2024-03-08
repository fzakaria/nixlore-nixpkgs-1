From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello-wayland: unstable-2023-10-26 -> 0-unstable-2024-03-04
Date: Fri, 08 Mar 2024 07:10:57 +0000
Message-ID: <294217.rc1517265014@nixpkgs.nixlore.dev>
In-Reply-To: <294217.patch.dfde14aa38ab@nixpkgs.nixlore.dev>
References: <294217@nixpkgs.nixlore.dev> <294217.patch.dfde14aa38ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294217#discussion_r1517265014
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hello-wayland/default.nix b/pkgs/applications/graphics/hello-wayland/default.nix
> @@ -5,13 +5,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "emersion";
>      repo = "hello-wayland";
> -    rev = "b631afa4f6fd86560ccbdb8c7b6fe42851c06a57";
> -    sha256 = "MaBzGZ05uCoeeiglFYHC40hQlPvtDw5sQhqXgtVDySc=";
> +    rev = "5f3a35def81116f0a74fcaf5a421d66c6700482d";
> +    sha256 = "gcLR8gosQlPPgFrxqmRQ6/59RjAfJNX6CcsYP+L+A58=";

```suggestion
    hash = "gcLR8gosQlPPgFrxqmRQ6/59RjAfJNX6CcsYP+L+A58=";
```
