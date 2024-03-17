From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Sun, 17 Mar 2024 02:29:19 +0000
Message-ID: <276937.rc1527399086@nixpkgs.nixlore.dev>
In-Reply-To: <276937.rc1527352809@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev> <276937.rc1527352809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#discussion_r1527399086
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buttermanager/package.nix b/pkgs/by-name/bu/buttermanager/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +, fetchFromGitHub
> +, python3
> +, qt5
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "buttermanager";
> +  version = "2.5.0";

To be expected, taking 3 months to merge already.
Thanks for the heads up! Updated.
