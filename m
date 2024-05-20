From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdos: init at 8
Date: Mon, 20 May 2024 15:17:30 +0000
Message-ID: <312710.rc1606916937@nixpkgs.nixlore.dev>
In-Reply-To: <312710.rc1605910074@nixpkgs.nixlore.dev>
References: <312710@nixpkgs.nixlore.dev> <312710.rc1605910074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312710#discussion_r1606916937
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdos/package.nix b/pkgs/by-name/hd/hdos/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    copyDesktopItems
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    makeWrapper ${openjdk11}/bin/java $out/bin/hdos \

Thanks!
