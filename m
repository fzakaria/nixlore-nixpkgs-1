From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: add pyodide
Date: Mon, 03 Mar 2025 15:51:46 +0000
Message-ID: <386756.rc1977757358@nixpkgs.nixlore.dev>
In-Reply-To: <386756.patch.f8742ed039bf@nixpkgs.nixlore.dev>
References: <386756@nixpkgs.nixlore.dev> <386756.patch.f8742ed039bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386756#discussion_r1977757358
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -167,6 +181,7 @@ python312.pkgs.buildPythonApplication rec {
>        inherit (nixosTests) open-webui;
>      };
>      updateScript = ./update.sh;
> +    inherit frontend;

Why `inherit` here?
