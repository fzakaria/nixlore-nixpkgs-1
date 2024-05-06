From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-zhooks: init at 0-unstable-10-31-2021
Date: Mon, 06 May 2024 01:23:09 +0000
Message-ID: <296562.rc1590466211@nixpkgs.nixlore.dev>
In-Reply-To: <296562.rc1590431328@nixpkgs.nixlore.dev>
References: <296562@nixpkgs.nixlore.dev> <296562.rc1590431328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296562#discussion_r1590466211
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-zhooks/package.nix b/pkgs/by-name/zs/zsh-zhooks/package.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchFromGitHub }:

I ran `nix run nixpkgs-unstable#nixfmt-rfc-style -- package.nix` with a fully updated unstable and the comma placement seems different than what you are suggesting. I've left it as it was from me running the tool, but if this is somehow wrong let me know.
