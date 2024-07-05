From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.5779 -> 1.7.5919
Date: Fri, 05 Jul 2024 03:16:12 +0000
Message-ID: <324113.rc1666188138@nixpkgs.nixlore.dev>
In-Reply-To: <324113.patch.7da8f10decfc@nixpkgs.nixlore.dev>
References: <324113@nixpkgs.nixlore.dev> <324113.patch.7da8f10decfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324113#discussion_r1666188138
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/linux.nix b/pkgs/by-name/pc/pcsx2/linux.nix
> @@ -55,23 +54,12 @@ llvmPackages_17.stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "PCSX2";
>      repo = "pcsx2";
> -    fetchSubmodules = true;
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-WiwnP5yoBy8bRLUPuCZ7z4nhIzrY8P29KS5ZjErM/A4=";
> +    # NOTE: Don't forget to change the hash in shaderc-patched.nix as well.
> +    sha256 = "sha256-cDugEbbz40uLPW64bcDGxfo1Y3ahYnEVaalfMp/J95s=";

```suggestion
    hash = "sha256-cDugEbbz40uLPW64bcDGxfo1Y3ahYnEVaalfMp/J95s=";
```
