From: "casaca24" <casaca24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klong: init at 20221212
Date: Fri, 20 Sep 2024 19:57:29 +0000
Message-ID: <341279.rc1769187953@nixpkgs.nixlore.dev>
In-Reply-To: <341279.rc1768887186@nixpkgs.nixlore.dev>
References: <341279@nixpkgs.nixlore.dev> <341279.rc1768887186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279#discussion_r1769187953
X-GitHub-Login: casaca24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klong/package.nix b/pkgs/by-name/kl/klong/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    installShellFiles
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -m 555 -Dt $out/bin kg kplot

thanks for the input, ill make it work
