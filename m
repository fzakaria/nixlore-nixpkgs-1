From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ghidra: init
Date: Wed, 22 Jan 2025 16:44:27 +0000
Message-ID: <375831.rc1925644538@nixpkgs.nixlore.dev>
In-Reply-To: <375831.rc1925613042@nixpkgs.nixlore.dev>
References: <375831@nixpkgs.nixlore.dev> <375831.rc1925613042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375831#discussion_r1925644538
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ghidra.nix b/nixos/modules/programs/ghidra.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ...
> +}:
> +
> +let
> +  cfg = config.programs.ghidra;
> +in
> +{
> +  options.programs.ghidra = {

Ah woops, thought nixos.programs had no maintainers/inherited them from their pkgs. counterpart. Added myself.
