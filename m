From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 10:41:50 +0000
Message-ID: <355785.rc1841998164@nixpkgs.nixlore.dev>
In-Reply-To: <355785.r2435713058@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.r2435713058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1841998164
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh
> @@ -0,0 +1,7 @@
> +#!/bin/sh
> +cd $(mktemp -d)
> +for i in %out%/share/porn-vault/*; do

Is it truly necessary to link the JS code here, could we not just do `node $out/...` via an absolute (Nix-store) path?
