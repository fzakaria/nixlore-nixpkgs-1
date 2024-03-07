From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshd-openpgp-auth: init at 0.3.0
Date: Thu, 07 Mar 2024 20:02:57 +0000
Message-ID: <292863.rc1516753502@nixpkgs.nixlore.dev>
In-Reply-To: <292863.rc1514980146@nixpkgs.nixlore.dev>
References: <292863@nixpkgs.nixlore.dev> <292863.rc1514980146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292863#discussion_r1516753502
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh-openpgp-auth/generic.nix b/pkgs/by-name/ss/ssh-openpgp-auth/generic.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  doCheck = true;
> +  nativeCheckInputs = [
> +    openssh
> +  ];
> +
> +  meta = with lib; {
> +    description = "Improve the security of SSH connections by providing a way to verify host keys using OpenPGP certificates";

> perhaps `description` should be another of the arguments passed via `package.nix`? having the same description for both packages doesn't feel right.

You are right, thanks!
