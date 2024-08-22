From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.blessings: drop
Date: Thu, 22 Aug 2024 14:33:40 +0000
Message-ID: <336152.rc1727179264@nixpkgs.nixlore.dev>
In-Reply-To: <336152.patch.b02dc5f58a4b@nixpkgs.nixlore.dev>
References: <336152@nixpkgs.nixlore.dev> <336152.patch.b02dc5f58a4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336152#discussion_r1727179264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -327,6 +327,7 @@ mapAliases ({
>    mrkd = throw "mrkd has been promoted to a top-level attribute name: `pkgs.mrkd`"; # added 2023-08-01
>    multi_key_dict = multi-key-dict; # added 2023-11-05
>    mutmut = throw "mutmut has been promoted to a top-level attribute name: `pkgs.mutmut`"; # added 2022-10-02
> +  n3fit = throw "n3fit has been removed since it relies on a dependency that was removed"; # added 2024-08-24

and here
