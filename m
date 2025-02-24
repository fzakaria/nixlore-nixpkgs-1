From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix typos in comments
Date: Mon, 24 Feb 2025 08:07:15 +0000
Message-ID: <384334.rc1967171455@nixpkgs.nixlore.dev>
In-Reply-To: <384334.patch.5aba99242eb2@nixpkgs.nixlore.dev>
References: <384334@nixpkgs.nixlore.dev> <384334.patch.5aba99242eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384334#discussion_r1967171455
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix b/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
>      hash = "sha256-5rvh3qNalpjamcBVQrnAW6GxhwPPlRxP5h045YDqvrM=";
>    };
>  
> -  # The Orignal Source code tries to execute `/usr/bin/blackbox` which is not valid in NixOS
> +  # The Original source code tries to execute `/usr/bin/blackbox` which is not valid in NixOS

```suggestion
  # The original source code tries to execute `/usr/bin/blackbox` which is not valid in NixOS
```
