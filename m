From: "yannickulrich" <yannickulrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] normaliz: init at 3.10.1
Date: Thu, 28 Dec 2023 13:27:34 +0000
Message-ID: <272530.rc1437668251@nixpkgs.nixlore.dev>
In-Reply-To: <272530.rc1418042416@nixpkgs.nixlore.dev>
References: <272530@nixpkgs.nixlore.dev> <272530.rc1418042416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272530#discussion_r1437668251
X-GitHub-Login: yannickulrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39882,6 +39882,8 @@ with pkgs;
>      inherit (linuxPackages) nvidia_x11;
>    };
>  
> +  normaliz = callPackage ../applications/science/math/normaliz { };

Ah, okay. Didn't realise. Fixed it now
