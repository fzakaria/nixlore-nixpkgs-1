From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add home-assistant custom component rct-power
Date: Fri, 09 May 2025 22:24:17 +0000
Message-ID: <405715.rc2082570951@nixpkgs.nixlore.dev>
In-Reply-To: <405715.patch.ad8ef7cf1a69@nixpkgs.nixlore.dev>
References: <405715@nixpkgs.nixlore.dev> <405715.patch.ad8ef7cf1a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405715#discussion_r2082570951
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rctclient/default.nix b/pkgs/development/python-modules/rctclient/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    #  pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "rctclient" ];
> +
> +  meta = with lib; {
> +    description = "Python implementation of the RCT Power GmbH Serial Communication Protocol";
> +    homepage = "https://github.com/weltenwort/python-rctclient";

This is not the repo that you are fetching the source from.
