From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Sat, 16 Mar 2024 23:43:32 +0000
Message-ID: <276937.rc1527352809@nixpkgs.nixlore.dev>
In-Reply-To: <276937.patch.dfb3450e0286@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev> <276937.patch.dfb3450e0286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#discussion_r1527352809
X-GitHub-Login: SebTM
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

https://github.com/egara/buttermanager/releases/tag/2.5.1 got already released ✌🏻
