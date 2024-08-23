From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.blessings: drop
Date: Fri, 23 Aug 2024 22:34:37 +0000
Message-ID: <336152.rc1729575125@nixpkgs.nixlore.dev>
In-Reply-To: <336152.rc1727178827@nixpkgs.nixlore.dev>
References: <336152@nixpkgs.nixlore.dev> <336152.rc1727178827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336152#discussion_r1729575125
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -513,6 +513,7 @@ mapAliases ({
>    recursivePthLoader = recursive-pth-loader; # added 2024-01-07
>    rednose = throw "rednose is no longer maintained (since February 2018)"; # added 2023-08-06
>    repeated_test = repeated-test; # added 2022-11-15
> +  reportengine = throw "reportengine has been removed, since it is unmaintained and broken"; # added 2024-08-21

I am not sure to see what is problematic here
