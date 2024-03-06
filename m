From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshd-openpgp-auth: init at 0.3.0
Date: Wed, 06 Mar 2024 18:47:31 +0000
Message-ID: <292863.rc1514986226@nixpkgs.nixlore.dev>
In-Reply-To: <292863.patch.88c9301627b0@nixpkgs.nixlore.dev>
References: <292863@nixpkgs.nixlore.dev> <292863.patch.88c9301627b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292863#discussion_r1514986226
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh-openpgp-auth/daemon.nix b/pkgs/by-name/ss/ssh-openpgp-auth/daemon.nix
> @@ -0,0 +1,8 @@
> +{ callPackage }:
> +
> +callPackage ./generic.nix {

```suggestion
callPackage ../ssh-openpgp-auth/generic.nix {
```

as you'll see mentioned later in the review, moving `daemon.nix` would allow not using `all-packages.nix`
