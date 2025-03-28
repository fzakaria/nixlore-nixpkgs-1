From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab-vim: init at 4.1.4
Date: Fri, 28 Mar 2025 22:47:53 +0000
Message-ID: <383891.rc2019521123@nixpkgs.nixlore.dev>
In-Reply-To: <383891.rc2019520835@nixpkgs.nixlore.dev>
References: <383891@nixpkgs.nixlore.dev> <383891.rc2019520835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383891#discussion_r2019521123
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7150,6 +7150,8 @@ self: super: with self; {
>      callPackage ../development/python-modules/jupyter-nbextensions-configurator
>        { };
>  
> +  jupyterlab-vim = callPackage ../development/python-modules/jupyterlab-vim { };

Sorry that the CI log is such a mess. I have submitted #394131 to make it nicer.
