From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Mon, 11 Mar 2024 08:51:15 +0000
Message-ID: <291176.rc1519336704@nixpkgs.nixlore.dev>
In-Reply-To: <291176.rc1519057214@nixpkgs.nixlore.dev>
References: <291176@nixpkgs.nixlore.dev> <291176.rc1519057214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291176#discussion_r1519336704
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1926,6 +1926,8 @@ with pkgs;
>  
>    kubevirt = callPackage ../tools/virtualization/kubevirt { };
>  
> +  lastversion = with python3Packages; toPythonApplication lastversion;

Sounds cool!

`all-packages.nix` is a huge source of merge conflicts and undiscoverable tweaks. Let's make it lighter.
