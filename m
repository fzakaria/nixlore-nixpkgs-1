From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polenum: init at 1.6.1-unstable-2024-07-30
Date: Fri, 20 Sep 2024 15:17:58 +0000
Message-ID: <342832.rc1768805198@nixpkgs.nixlore.dev>
In-Reply-To: <342832.patch.e561362a3775@nixpkgs.nixlore.dev>
References: <342832@nixpkgs.nixlore.dev> <342832.patch.e561362a3775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342832#discussion_r1768805198
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polenum/package.nix b/pkgs/by-name/po/polenum/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  propagatedBuildInputs = with python3.pkgs; [
> +    impacket
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -vD $pname.py $out/bin/$pname

Looks like that no wrapper is needed.
