From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.6.10 -> 0.6.11
Date: Tue, 27 May 2025 19:50:30 +0000
Message-ID: <411499.rc2110069757@nixpkgs.nixlore.dev>
In-Reply-To: <411499.patch.4d5d4ef221f6@nixpkgs.nixlore.dev>
References: <411499@nixpkgs.nixlore.dev> <411499.patch.4d5d4ef221f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411499#discussion_r2110069757
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -189,6 +179,7 @@ python3Packages.buildPythonApplication rec {
>        pytube
>        pyxlsb
>        qdrant-client
> +      starlette-compress

Please add this package so the list stay alphabetically sorted.
