From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc1541: 4.1 -> unstable-2024-02-29
Date: Sun, 02 Mar 2025 14:20:42 +0000
Message-ID: <365193.rc1976639812@nixpkgs.nixlore.dev>
In-Reply-To: <365193.patch.0a31a79c31c6@nixpkgs.nixlore.dev>
References: <365193@nixpkgs.nixlore.dev> <365193.patch.0a31a79c31c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365193#discussion_r1976639812
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc1541/package.nix b/pkgs/by-name/cc/cc1541/package.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "unstable-2024-02-29";
>  
>    src = fetchFromBitbucket {
>      owner = "ptv_claus";
>      repo = "cc1541";
> -    rev = finalAttrs.version;
> -    hash = "sha256-b8cEGC3WxrjebQjed/VD9SIWkiQpNaE2yW+bQRCtmSs=";
> +    rev = "f51ba77";

```suggestion
    rev = "f51ba77478b0e135b6e6ace24180a708850295bb";
```
You must use the full commit hash.
