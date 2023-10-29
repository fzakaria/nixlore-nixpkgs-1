From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revolver: init at 0.2.3
Date: Sun, 29 Oct 2023 01:34:26 +0000
Message-ID: <263960.rc1375353359@nixpkgs.nixlore.dev>
In-Reply-To: <263960.rc1375283582@nixpkgs.nixlore.dev>
References: <263960@nixpkgs.nixlore.dev> <263960.rc1375283582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263960#discussion_r1375353359
X-GitHub-Login: jfvillablanca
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

i figured it was used like a library by other scripts so I placed it under pkgs/development/tools
