From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revolver: init at 0.2.3
Date: Sat, 28 Oct 2023 17:06:00 +0000
Message-ID: <263960.rc1375283582@nixpkgs.nixlore.dev>
In-Reply-To: <263960.patch.0f9c39b8070a@nixpkgs.nixlore.dev>
References: <263960@nixpkgs.nixlore.dev> <263960.patch.0f9c39b8070a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263960#discussion_r1375283582
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42098,4 +42098,6 @@ with pkgs;
>    code-maat = callPackage ../development/tools/code-maat {};
>  
>    mdhtml = callPackage ../tools/text/mdhtml { };
> +
> +  revolver = callPackage ../development/tools/revolver { };

please use `pkgs/by-name` and remove this line
