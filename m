From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-kwallet: init at 3.03, kwalletcli: autoformat
Date: Mon, 04 Nov 2024 20:39:41 +0000
Message-ID: <344299.rc1828351139@nixpkgs.nixlore.dev>
In-Reply-To: <344299.rc1826564853@nixpkgs.nixlore.dev>
References: <344299@nixpkgs.nixlore.dev> <344299.rc1826564853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344299#discussion_r1828351139
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kwalletcli/default.nix b/pkgs/tools/security/kwalletcli/default.nix
> @@ -1,5 +1,14 @@
> -{ mkDerivation, fetchFromGitHub, lib, makeWrapper, pkg-config
> -, kcoreaddons, ki18n, kwallet, mksh, pinentry-qt }:
> +{ mkDerivation
> +, fetchFromGitHub

Ah indeed, I accidentally used nixpkgs-fmt. I redid it with nixfmt.
