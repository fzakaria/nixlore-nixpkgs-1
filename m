From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Sun, 12 May 2024 21:48:49 +0000
Message-ID: <310701.rc1597721416@nixpkgs.nixlore.dev>
In-Reply-To: <310701.patch.eb5bf850da1e@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.patch.eb5bf850da1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1597721416
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9727,6 +9727,7 @@ self: super: with self; {
>  
>    pandas-stubs = callPackage ../development/python-modules/pandas-stubs { };
>  
> +

Please remove this newline added by this specific commit
