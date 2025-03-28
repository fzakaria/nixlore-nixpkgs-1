From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab-vim: init at 4.1.4
Date: Fri, 28 Mar 2025 09:58:28 +0000
Message-ID: <383891.rc2018281938@nixpkgs.nixlore.dev>
In-Reply-To: <383891.patch.f8f7f45376b9@nixpkgs.nixlore.dev>
References: <383891@nixpkgs.nixlore.dev> <383891.patch.f8f7f45376b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383891#discussion_r2018281938
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6915,6 +6915,8 @@ self: super: with self; {
>  
>    jupyterlab-server = callPackage ../development/python-modules/jupyterlab-server { };
>  
> +  jupyterlab-vim = callPackage ../development/python-modules/jupyterlab-vim { };

There is a merge conflict on this line, please fix :)
