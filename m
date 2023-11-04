From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passmark-performancetest: init at 11.0.1002
Date: Sat, 04 Nov 2023 10:52:08 +0000
Message-ID: <261158.rc1382371947@nixpkgs.nixlore.dev>
In-Reply-To: <261158.rc1382371310@nixpkgs.nixlore.dev>
References: <261158@nixpkgs.nixlore.dev> <261158.rc1382371310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261158#discussion_r1382371947
X-GitHub-Login: NeverBehave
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

Ah they changed their versioning recently. I guess maybe add it as a special case for now?
