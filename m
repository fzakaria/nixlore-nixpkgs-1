From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2024.4.2 -> 2024.5.2
Date: Mon, 20 May 2024 19:16:05 +0000
Message-ID: <311871.rc1607170498@nixpkgs.nixlore.dev>
In-Reply-To: <311871.rc1607159146@nixpkgs.nixlore.dev>
References: <311871@nixpkgs.nixlore.dev> <311871.rc1607159146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311871#discussion_r1607170498
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -19,14 +19,14 @@ let
>  in
>  python.pkgs.buildPythonApplication rec {
>    pname = "esphome";
> -  version = "2024.4.2";
> +  version = "2024.5.0";

We will, but this release contains breaking changes, so it has to wait.
