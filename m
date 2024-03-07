From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshd-openpgp-auth: init at 0.3.0
Date: Thu, 07 Mar 2024 20:02:32 +0000
Message-ID: <292863.rc1516753080@nixpkgs.nixlore.dev>
In-Reply-To: <292863.rc1514972258@nixpkgs.nixlore.dev>
References: <292863@nixpkgs.nixlore.dev> <292863.rc1514972258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292863#discussion_r1516753080
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11643,6 +11643,8 @@ with pkgs;
>  
>    ssh-copy-id = callPackage ../tools/networking/openssh/copyid.nix { };
>  
> +  sshd-openpgp-auth = callPackage ../by-name/ss/ssh-openpgp-auth/daemon.nix { };

Discussed in the other thread.
