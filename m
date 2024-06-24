From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.6.1 -> 0.6.1-unstable-2024-04-16
Date: Mon, 24 Jun 2024 20:03:58 +0000
Message-ID: <318718.rc1651552648@nixpkgs.nixlore.dev>
In-Reply-To: <318718.patch.1b6089e945d6@nixpkgs.nixlore.dev>
References: <318718@nixpkgs.nixlore.dev> <318718.patch.1b6089e945d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318718#discussion_r1651552648
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notary/package.nix b/pkgs/by-name/no/notary/package.nix
> @@ -1,41 +1,24 @@
> [...]
> +buildGoModule {
>    pname = "notary";
> -  version = "0.6.1";
> -  gitcommit = "d6e1431f";
> +  version = "0.6.1-unstable-2024-04-16";
>  
>    src = fetchFromGitHub {
>      owner = "theupdateframework";

```suggestion
    owner = "notaryproject";
```
