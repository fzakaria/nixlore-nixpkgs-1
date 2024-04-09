From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insync-nautilus: init at 3.8.7.50516
Date: Tue, 09 Apr 2024 07:58:25 +0000
Message-ID: <302422.rc1557154846@nixpkgs.nixlore.dev>
In-Reply-To: <302422.rc1557019953@nixpkgs.nixlore.dev>
References: <302422@nixpkgs.nixlore.dev> <302422.rc1557019953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302422#discussion_r1557154846
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync-nautilus/package.nix b/pkgs/by-name/in/insync-nautilus/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out
> +    cp -R usr/share $out/
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

okay, I set fromSource
