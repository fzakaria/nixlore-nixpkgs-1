From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Mon, 20 Oct 2025 22:39:16 +0000
Message-ID: <423945.rc2446286378@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2445761401@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2445761401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2446286378
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15853,6 +15853,8 @@ self: super: with self; {
>  
>    regex = callPackage ../development/python-modules/regex { };
>  
> +  regina-normal = toPythonModule (pkgs.regina-normal.override { python3 = python; });

There are no python packages that depend on regina-rexx, so it should be fine.
