From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Fri, 05 Jan 2024 12:22:38 +0000
Message-ID: <278907.rc1442811821@nixpkgs.nixlore.dev>
In-Reply-To: <278907@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#discussion_r1442811821
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/redbean/package.nix b/pkgs/by-name/ra/redbean/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  dontFixup = true; # essential, otherwise cosmopolitcan libc exec-header gets corrupted
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    ls -la

no need for debug prints
