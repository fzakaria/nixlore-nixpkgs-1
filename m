From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ghidra: init
Date: Wed, 22 Jan 2025 16:10:18 +0000
Message-ID: <375831.rc1925591236@nixpkgs.nixlore.dev>
In-Reply-To: <375831.patch.6a3f025e54d8@nixpkgs.nixlore.dev>
References: <375831@nixpkgs.nixlore.dev> <375831.patch.6a3f025e54d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375831#discussion_r1925591236
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ghidra.nix b/nixos/modules/programs/ghidra.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +
> +let
> +  cfg = config.programs.ghidra;
> +in
> +{
> +  options.programs.ghidra = {
> +    enable = lib.mkEnableOption "Software reverse engineering (SRE) suite of tools";

```suggestion
    enable = lib.mkEnableOption "ghidra, a software reverse engineering (SRE) suite of tools";
```
