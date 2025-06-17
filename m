From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-firmware-utils: init at 2024.04.20
Date: Tue, 17 Jun 2025 16:51:10 +0000
Message-ID: <415414.rc2152734142@nixpkgs.nixlore.dev>
In-Reply-To: <415414.patch.1155da2fa740@nixpkgs.nixlore.dev>
References: <415414@nixpkgs.nixlore.dev> <415414.patch.1155da2fa740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415414#discussion_r2152734142
X-GitHub-Login: BonusPlay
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

prefer `let in` to `rec` https://github.com/NixOS/nixpkgs/issues/315337
