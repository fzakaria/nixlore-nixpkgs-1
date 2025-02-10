From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragmap: fix compilation issue
Date: Mon, 10 Feb 2025 08:36:28 +0000
Message-ID: <380749.rc1948593257@nixpkgs.nixlore.dev>
In-Reply-To: <380749.patch.da0531911b69@nixpkgs.nixlore.dev>
References: <380749@nixpkgs.nixlore.dev> <380749.patch.da0531911b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380749#discussion_r1948593257
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
> @@ -53,16 +57,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  meta = {
>      description = "Open Source version of Dragen mapper for genomics";
>      mainProgram = "dragen-os";
>      longDescription = ''
>        DRAGMAP is an open-source software implementation of the DRAGEN mapper,
>        which the Illumina team created to procude the same results as their
>        proprietary DRAGEN hardware.
>      '';

```suggestion
    '';
    homepage = "https://github.com/Illumina/DRAGMAP";
    changelog = "https://github.com/Illumina/DRAGMAP/releases/tag/${finalAttrs.version}";
```
