From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passmark-performancetest: init at 11.0.1002
Date: Mon, 04 Dec 2023 21:52:45 +0000
Message-ID: <261158.rc1414552448@nixpkgs.nixlore.dev>
In-Reply-To: <261158.rc1382371310@nixpkgs.nixlore.dev>
References: <261158@nixpkgs.nixlore.dev> <261158.rc1382371310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261158#discussion_r1414552448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/passmark-performancetest/default.nix b/pkgs/tools/misc/passmark-performancetest/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, curl
> +, unzip
> +, ncurses5
> +, autoPatchelfHook
> +}:
> +let
> +  version = "10.2.1003";
> +  versionUri = builtins.replaceStrings ["."] ["_"] version;

nope, that is not the case. Just upload them to web.archive.org but we loose auto updates.
