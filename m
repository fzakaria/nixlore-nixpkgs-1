From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ghidra: init
Date: Tue, 18 Feb 2025 08:53:39 +0000
Message-ID: <375831.rc1959314739@nixpkgs.nixlore.dev>
In-Reply-To: <375831.rc1959287502@nixpkgs.nixlore.dev>
References: <375831@nixpkgs.nixlore.dev> <375831.rc1959287502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375831#discussion_r1959314739
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ghidra.nix b/nixos/modules/programs/ghidra.nix
> @@ -0,0 +1,47 @@
> [...]
> +  cfg = config.programs.ghidra;
> +in
> +{
> +  options.programs.ghidra = {
> +    enable = lib.mkEnableOption "Ghidra, a software reverse engineering (SRE) suite of tools";
> +
> +    gdb = lib.mkOption {
> +      default = false;

fair enough, thanks! I applied the diff
