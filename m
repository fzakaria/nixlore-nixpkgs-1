From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] inter-nerdfont: init at 4.0
Date: Thu, 11 Jul 2024 15:35:47 +0000
Message-ID: <326331.rc1674240456@nixpkgs.nixlore.dev>
In-Reply-To: <326331.patch.04b872f9e216@nixpkgs.nixlore.dev>
References: <326331@nixpkgs.nixlore.dev> <326331.patch.04b872f9e216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326331#discussion_r1674240456
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28931,6 +28931,8 @@ with pkgs;
>  
>    inter = callPackage ../data/fonts/inter { };
>  
> +  inter-nerdfont = callPackage ../by-name/in/inter-nerdfont/package.nix { };
> +

```suggestion
```

this is unneeded with by-name
