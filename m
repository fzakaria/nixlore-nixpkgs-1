From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 01:05:35 +0000
Message-ID: <285660.rc1475392709@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1475366778@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1475366778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475392709
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xppen/default.nix b/pkgs/tools/misc/xppen/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  dontBuild = true;
> +  dontCheck = true;
> +
> +  unpackPhase = ''
> +        runHook preUnpack
> +        tar xzvf ${src} --strip-components=1
> +        runHook postUnpack
> +  '';

Oh my god, I tried it and it works like a charm!
