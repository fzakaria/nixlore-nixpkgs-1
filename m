From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kagiapi: init at 0.2.1-unstable-2025-04-18
Date: Tue, 10 Jun 2025 17:59:48 +0000
Message-ID: <414783.rc2138490811@nixpkgs.nixlore.dev>
In-Reply-To: <414783.rc2134106374@nixpkgs.nixlore.dev>
References: <414783@nixpkgs.nixlore.dev> <414783.rc2134106374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414783#discussion_r2138490811
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7374,6 +7374,8 @@ self: super: with self; {
>  
>    kaggle = callPackage ../development/python-modules/kaggle { };
>  
> +  kagiapi = callPackage ../development/python-modules/kagiapi { };
> +

Sorry for that. I mistook the package to be primarily an application (perhaps I got two different GitHub projects mixed up while reviewing), but it clearly to be used as a library.
In that sense you are right and this does not need to be done.
