From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-firmware-utils: init at 2024.04.20
Date: Tue, 17 Jun 2025 18:49:19 +0000
Message-ID: <415414.rc2152951864@nixpkgs.nixlore.dev>
In-Reply-To: <415414.rc2152734142@nixpkgs.nixlore.dev>
References: <415414@nixpkgs.nixlore.dev> <415414.rc2152734142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415414#discussion_r2152951864
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix
> @@ -0,0 +1,24 @@
> +{
> +  buildGhidraExtension,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +buildGhidraExtension rec {

fwiw, the linked issue argues _against_ nitpicking between `let in` and `rec`.

However, it does have a point in using `finalAttrs`, so I'll update it to use that instead. Haven't thought about it before because this is copy-pasted from one of the other existing Ghidra extensions.
