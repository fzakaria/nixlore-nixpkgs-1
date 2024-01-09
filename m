From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2023.12.35 -> 2024.1.11 rebrand from rtx
Date: Tue, 09 Jan 2024 10:44:29 +0000
Message-ID: <279158.rc1445926150@nixpkgs.nixlore.dev>
In-Reply-To: <279158.patch.d744e65324a1@nixpkgs.nixlore.dev>
References: <279158@nixpkgs.nixlore.dev> <279158.patch.d744e65324a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279158#discussion_r1445926150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mise/default.nix b/pkgs/tools/misc/mise/default.nix
> @@ -51,25 +55,25 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
>    meta = {
> -    homepage = "https://github.com/jdx/rtx";
> -    description = "Polyglot runtime manager (asdf rust clone)";
> -    changelog = "https://github.com/jdx/rtx/releases/tag/v${version}";
> +    homepage = "https://mise.jdx.dev";
> +    description = "dev tools, env vars, task runner";

```suggestion
    description = "The front-end to your dev env";
```
That's probably a bit more descriptive
