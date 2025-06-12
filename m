From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Thu, 12 Jun 2025 09:47:43 +0000
Message-ID: <397284.rc2142224803@nixpkgs.nixlore.dev>
In-Reply-To: <397284.rc2138408270@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev> <397284.rc2138408270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#discussion_r2142224803
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desktoppr/package.nix b/pkgs/by-name/de/desktoppr/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = [
> +    swift
> +    swiftpm
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D $(swiftpmBinPath)/desktoppr -m 755 $out/bin/desktoppr

Oh
