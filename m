From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpexs: 18.4.1 -> 20.1.0
Date: Fri, 02 Aug 2024 16:17:39 +0000
Message-ID: <331554.rc1702062113@nixpkgs.nixlore.dev>
In-Reply-To: <331554.patch.4bc976760807@nixpkgs.nixlore.dev>
References: <331554@nixpkgs.nixlore.dev> <331554.patch.4bc976760807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331554#discussion_r1702062113
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jpexs/default.nix b/pkgs/development/tools/jpexs/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "jpexs";
> -  version = "18.4.1";
> +  version = "20.1.0";
>  
>    src = fetchzip {
>      url = "https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version${version}/ffdec_${version}.zip";
> -    sha256 = "sha256-aaEL3xJZkFw78zo3IyauWJM9kOo0rJTUSKmWsv9xQZ8=";
> +    sha256 = "sha256-fLG29PsLJkuCMu0kXHWdFg0Lnvw79O1nQKNVqw2PJBA=";

```suggestion
    hash = "sha256-ytGtylhyNSdKfuPclZRJasOb/cskW65hMd4NM/q+/Ko=";
```
Try changing the hash here from the `specified` one in the error to the `got` one.

The `sha256` -> `hash` change is unrelated (we're trying to replace `sha256` with `hash` in nixpkgs)
