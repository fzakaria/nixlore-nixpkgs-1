From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixlet: init at 0.33.5
Date: Sat, 19 Oct 2024 08:26:39 +0000
Message-ID: <344798.rc1807244521@nixpkgs.nixlore.dev>
In-Reply-To: <344798.patch.1a2038b4483b@nixpkgs.nixlore.dev>
References: <344798@nixpkgs.nixlore.dev> <344798.patch.1a2038b4483b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344798#discussion_r1807244521
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixlet/package.nix b/pkgs/by-name/pi/pixlet/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  buildInputs = [
> +    libwebp
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $GOPATH/bin/pixlet $out/bin/
> +  '';

`runHook preInstall`, `runHook postInstall`
