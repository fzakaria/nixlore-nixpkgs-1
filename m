From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icoextract: use thumbnailer from upstream
Date: Tue, 09 Jul 2024 09:37:54 +0000
Message-ID: <312909.rc1670140241@nixpkgs.nixlore.dev>
In-Reply-To: <312909@nixpkgs.nixlore.dev>
References: <312909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312909#discussion_r1670140241
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -231,6 +231,7 @@ mapAliases ({
>    htmllaundry = throw "htmllaundry has been removed because it is abandoned"; # added 2024-06-04
>    HTSeq = htseq; # added 2023-02-19
>    hyperkitty = throw "Please use pkgs.mailmanPackages.hyperkitty"; # added 2022-04-29
> +  icoextract = throw "icoextract has been promoted to a top-level attribute name: `pkgs.icoextract`"; # added 2024-07-07

Could this package be used as a python module?
