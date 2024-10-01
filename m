From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tetrio-plus: split into seperate derivation
Date: Tue, 01 Oct 2024 15:00:08 +0000
Message-ID: <341251.rc1783025076@nixpkgs.nixlore.dev>
In-Reply-To: <341251.patch.d7d7797b1325@nixpkgs.nixlore.dev>
References: <341251@nixpkgs.nixlore.dev> <341251.patch.d7d7797b1325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341251#discussion_r1783025076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrio-plus/package.nix b/pkgs/by-name/te/tetrio-plus/package.nix
> @@ -148,16 +148,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    meta = {
> -    description = "TETR.IO customization tool suite";
> -    downloadPage = "https://gitlab.com/UniQMG/tetrio-plus/-/releases";
> +    description = "Modified TETR.IO desktop app.asar with many customization tools";
> +    longDescription = ''
> +      Modified TETR.IO desktop app.asar with the TETR.IO PLUS customization toolkit.
> +

```suggestion
```

longDescription should not repeat description
