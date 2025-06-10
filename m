From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] l2tpns: init at 2.4.1
Date: Tue, 10 Jun 2025 14:25:15 +0000
Message-ID: <413644.rc2138050378@nixpkgs.nixlore.dev>
In-Reply-To: <413644.patch.326e8b9c8f23@nixpkgs.nixlore.dev>
References: <413644@nixpkgs.nixlore.dev> <413644.patch.326e8b9c8f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413644#discussion_r2138050378
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/l2/l2tpns/package.nix b/pkgs/by-name/l2/l2tpns/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  preInstall = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/$out/lib
> +    mkdir -p $out/etc/l2tpns
> +    mkdir -p $out/etc/needrestart
> +    mkdir -p $out/share/man/man5
> +    mkdir -p $out/share/man/man8
> +  '';

does the build script/makefile not do this for you?
