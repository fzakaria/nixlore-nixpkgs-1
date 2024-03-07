From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshd-openpgp-auth: init at 0.3.0
Date: Thu, 07 Mar 2024 19:59:12 +0000
Message-ID: <292863.rc1516749079@nixpkgs.nixlore.dev>
In-Reply-To: <292863.rc1514986226@nixpkgs.nixlore.dev>
References: <292863@nixpkgs.nixlore.dev> <292863.rc1514986226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292863#discussion_r1516749079
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh-openpgp-auth/daemon.nix b/pkgs/by-name/ss/ssh-openpgp-auth/daemon.nix
> @@ -0,0 +1,8 @@
> +{ callPackage }:
> +
> +callPackage ./generic.nix {

I too wanted that, but it won't pass CI, here's the error you'd get:

```
Running nixpkgs-check-by-name..
pkgs/by-name/ss/sshd-openpgp-auth: File package.nix at line 3 contains the path expression "../ssh-openpgp-auth/generic.nix" which may point outside the directory of that package.
Validation failed, see above errors
Cleaning up.. Done
```
