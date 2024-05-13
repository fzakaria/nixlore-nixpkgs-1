From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{pxml,cadquery,globre,cryptacular,pathlib}, cq-editor: remove
Date: Mon, 13 May 2024 14:59:58 +0000
Message-ID: <311201.rc1598627003@nixpkgs.nixlore.dev>
In-Reply-To: <311201.patch.65cb72413c65@nixpkgs.nixlore.dev>
References: <311201@nixpkgs.nixlore.dev> <311201.patch.65cb72413c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311201#discussion_r1598627003
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -231,6 +231,7 @@ mapAliases ({
>    clang_10 = throw "clang_10 has been removed from nixpkgs"; # Added 2024-01-26
>    clang_11 = throw "clang_11 has been removed from nixpkgs"; # Added 2023-01-24
>  
> +  cq-editor = throw "cq-editor has been revomed, as it use a dependency that was disabled since python 3.8 and was last updated in 2021";

```suggestion
  cq-editor = throw "cq-editor has been removed, as it use a dependency that was disabled since python 3.8 and was last updated in 2021";
```
