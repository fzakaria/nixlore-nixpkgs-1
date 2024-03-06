From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshd-openpgp-auth: init at 0.3.0
Date: Wed, 06 Mar 2024 18:37:26 +0000
Message-ID: <292863.rc1514974307@nixpkgs.nixlore.dev>
In-Reply-To: <292863.patch.e33a3e4c7aad@nixpkgs.nixlore.dev>
References: <292863@nixpkgs.nixlore.dev> <292863.patch.e33a3e4c7aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292863#discussion_r1514974307
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh-openpgp-auth/generic.nix b/pkgs/by-name/ss/ssh-openpgp-auth/generic.nix
> @@ -0,0 +1,82 @@
> [...]
> +, bzip2
> +, nettle
> +, openssl
> +, sqlite
> +, stdenv
> +, darwin
> +, openssh
> +# The arguments that cannot be empty

```suggestion
# The arguments passed by package.nix
```

technically, none of the arguments can be empty, the others are just autofilled by callPackage.
