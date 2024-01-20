From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 09:19:07 +0000
Message-ID: <282133.rc1460319258@nixpkgs.nixlore.dev>
In-Reply-To: <282133.rc1460104077@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.rc1460104077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460319258
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39362,6 +39362,10 @@ with pkgs;
>  
>    fasthenry = callPackage ../applications/science/physics/fasthenry { };
>  
> +  fastcap = callPackage ../applications/science/physics/fastcap {
> +    texlive = texlive.combine { inherit (texlive) scheme-medium; };
> +  };
> +

Didn't realize that the change was implemented. I'll move the code.
