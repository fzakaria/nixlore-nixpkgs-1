From: "fndov" <fndov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixedit: init at 1.0.0
Date: Wed, 16 Oct 2024 23:57:37 +0000
Message-ID: <349119.rc1803926414@nixpkgs.nixlore.dev>
In-Reply-To: <349119.rc1803924064@nixpkgs.nixlore.dev>
References: <349119@nixpkgs.nixlore.dev> <349119.rc1803924064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349119#discussion_r1803926414
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    if ! uname -a | grep "NixOS" > /dev/null; then
> +      echo "This package can only be installed on NixOS."
> +      exit 1
> +    fi

my package interacts with NixOS and is not designed to run on any other distro or mac.
