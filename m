From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satellite: init at 0.4.2
Date: Sun, 25 Feb 2024 12:49:40 +0000
Message-ID: <289156.rc1501814606@nixpkgs.nixlore.dev>
In-Reply-To: <289156.rc1499867717@nixpkgs.nixlore.dev>
References: <289156@nixpkgs.nixlore.dev> <289156.rc1499867717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289156#discussion_r1501814606
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satellite/package.nix b/pkgs/by-name/sa/satellite/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +, wrapGAppsHook
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "satellite";
> +  version = "0.4.2";
> +
> +  format = "setuptools";

Thanks for the great suggestion!
