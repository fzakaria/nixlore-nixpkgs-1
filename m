From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Tue, 17 Dec 2024 13:20:18 +0000
Message-ID: <365111.rc1888508788@nixpkgs.nixlore.dev>
In-Reply-To: <365111.patch.af7a398a24d9@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.patch.af7a398a24d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1888508788
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10751,6 +10761,10 @@ self: super: with self; {
>  
>    pyzipper = callPackage ../development/python-modules/pyzipper { };
>  
> +  pyzstd = callPackage ../development/python-modules/pyzstd { };
> +
> +  pkutils = callPackage ../development/python-modules/pkutils { };

`pkutils` doesn't exist [(see failing CI)](https://github.com/NixOS/nixpkgs/actions/runs/12335344878/job/34426651988?pr=365111)
