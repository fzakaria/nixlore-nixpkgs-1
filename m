From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmpwn: init at 0.97b
Date: Mon, 18 Nov 2024 13:57:48 +0000
Message-ID: <265630.rc1846635236@nixpkgs.nixlore.dev>
In-Reply-To: <265630.patch.0ef601653342@nixpkgs.nixlore.dev>
References: <265630@nixpkgs.nixlore.dev> <265630.patch.0ef601653342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265630#discussion_r1846635236
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snmpwn/package.nix b/pkgs/by-name/sn/snmpwn/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  stdenv,
> +  lib,
> +  net-snmp,
> +  bundlerEnv,
> +  fetchFromGitHub,
> +}: let

Please format with the new formatter.
