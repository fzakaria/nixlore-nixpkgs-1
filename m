From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karlyriceditor: init at 3.3
Date: Sun, 18 May 2025 08:10:02 +0000
Message-ID: <408147.rc2094426523@nixpkgs.nixlore.dev>
In-Reply-To: <408147.patch.0625ffaf9dce@nixpkgs.nixlore.dev>
References: <408147@nixpkgs.nixlore.dev> <408147.patch.0625ffaf9dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408147#discussion_r2094426523
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karlyriceditor/package.nix b/pkgs/by-name/ka/karlyriceditor/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    ffmpeg_4
> +    qt6.qtmultimedia
> +  ];
> +
> +  installPhase =

The `runHook preInstall` and `runHook postInstall` should be added before and after the condition
