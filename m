From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oscscreen: init at unstable-2023-03-23
Date: Thu, 22 Feb 2024 20:03:29 +0000
Message-ID: <290148.rc1499874729@nixpkgs.nixlore.dev>
In-Reply-To: <290148.patch.3cbe64e9d15e@nixpkgs.nixlore.dev>
References: <290148@nixpkgs.nixlore.dev> <290148.patch.3cbe64e9d15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290148#discussion_r1499874729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16766,4 +16766,6 @@ self: super: with self; {
>    zxing-cpp = callPackage ../development/python-modules/zxing-cpp {
>      libzxing-cpp = pkgs.zxing-cpp;
>    };
> +
> +  oscscreen = callPackage ../development/python-modules/oscscreen { };

Please keep the sorting intact by sorting in the new package
