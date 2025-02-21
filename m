From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socket_vmnet: init at 1.1.4
Date: Fri, 21 Feb 2025 19:25:37 +0000
Message-ID: <288822.rc1966057301@nixpkgs.nixlore.dev>
In-Reply-To: <288822.patch.9203cdff5182@nixpkgs.nixlore.dev>
References: <288822@nixpkgs.nixlore.dev> <288822.patch.9203cdff5182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288822#discussion_r1966057301
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socket_vmnet/package.nix b/pkgs/by-name/so/socket_vmnet/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  preConfigure = ''
> +    export DESTDIR=$out
> +    export PREFIX=/
> +    export VERSION=${src.rev}
> +  '';
> +
> +  installPhase = ''

runHook {pre,post}Install
