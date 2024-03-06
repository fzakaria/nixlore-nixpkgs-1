From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshd-openpgp-auth: init at 0.3.0
Date: Wed, 06 Mar 2024 18:35:27 +0000
Message-ID: <292863.rc1514972258@nixpkgs.nixlore.dev>
In-Reply-To: <292863.patch.88c9301627b0@nixpkgs.nixlore.dev>
References: <292863@nixpkgs.nixlore.dev> <292863.patch.88c9301627b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292863#discussion_r1514972258
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11643,6 +11643,8 @@ with pkgs;
>  
>    ssh-copy-id = callPackage ../tools/networking/openssh/copyid.nix { };
>  
> +  sshd-openpgp-auth = callPackage ../by-name/ss/ssh-openpgp-auth/daemon.nix { };

instead of using `all-packages.nix` (which can cause issues like merge conflicts), how about moving `daemon.nix` to `by-name/ss/sshd-openpgp-auth/package.nix`?
