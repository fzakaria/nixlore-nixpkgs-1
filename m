From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cemu-ti: unstable-2022-06-29 -> 2.0
Date: Thu, 19 Sep 2024 19:14:24 +0000
Message-ID: <342156.rc1767480838@nixpkgs.nixlore.dev>
In-Reply-To: <342156.patch.0c6899809a43@nixpkgs.nixlore.dev>
References: <342156@nixpkgs.nixlore.dev> <342156.patch.0c6899809a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342156#discussion_r1767480838
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cemu-ti/default.nix b/pkgs/applications/science/math/cemu-ti/default.nix
> @@ -1,39 +1,39 @@
> [...]
> -    rev = "880d391ba9f8b7b2ec36ab9b45a34e9ecbf744e9";
> -    hash = "sha256-aFwGZJceh1jEP8cEajY5wYlSaFuNhYvSoZ/E1QDfJEI=";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-fohsIJrvPDMmYHoPbmYQlKLMnj/B3XEBaerZYuqxvd8=";
>      fetchSubmodules = true;
>    };
>  
> +  sourceRoot = "/build/source/gui/qt/";

```suggestion
  sourceRoot = "${finalAttrs.src.name}/gui/qt/";
```
