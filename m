From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshd-openpgp-auth: init at 0.3.0
Date: Sun, 10 Mar 2024 18:50:01 +0000
Message-ID: <292863.rc1518958988@nixpkgs.nixlore.dev>
In-Reply-To: <292863.rc1514986226@nixpkgs.nixlore.dev>
References: <292863@nixpkgs.nixlore.dev> <292863.rc1514986226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292863#discussion_r1518958988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh-openpgp-auth/daemon.nix b/pkgs/by-name/ss/ssh-openpgp-auth/daemon.nix
> @@ -0,0 +1,8 @@
> +{ callPackage }:
> +
> +callPackage ./generic.nix {

> oh huh. i guess only packages in the legacy category hierarchy are allowed to intermingle. maybe just add a comment at the top of `daemon.nix` explaining why it is called via `all-packages.nix`, otherwise it might seem like the file is unused.

Sure, sounds good to me.
