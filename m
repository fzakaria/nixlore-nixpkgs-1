From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geist-font: init at 1.1.0
Date: Mon, 30 Oct 2023 16:42:27 +0000
Message-ID: <264285.rc1376522560@nixpkgs.nixlore.dev>
In-Reply-To: <264285.rc1375915118@nixpkgs.nixlore.dev>
References: <264285@nixpkgs.nixlore.dev> <264285.rc1375915118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264285#discussion_r1376522560
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "geist-font";
> +    rev = version;
> +    hash = "sha256-WAzNsA80qhBvhutYoHTbp7QbcScNfGWBKIvOA3/ERlc=";
> +  };
> +
> +  postInstall = ''
> +    install -Dm444 packages/next/dist/fonts/geist-{mono,sans}/*.woff2 -t $out/share/fonts/woff2
> +  '';

`postInstall` is part of the install phase, there is nothing "semantically incorrect" here
