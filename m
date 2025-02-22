From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Sat, 22 Feb 2025 22:37:24 +0000
Message-ID: <384329.rc1966615638@nixpkgs.nixlore.dev>
In-Reply-To: <384329.rc1966605134@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.rc1966605134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1966615638
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6380,6 +6380,8 @@ self: super: with self; {
>  
>    infinity = callPackage ../development/python-modules/infinity { };
>  
> +  inflate64 = callPackage ../development/python-modules/inflate64 { };
> +

Done.
