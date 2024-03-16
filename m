From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelife-label-printer: init at 1.2.1
Date: Sat, 16 Mar 2024 16:24:17 +0000
Message-ID: <290455.rc1527196778@nixpkgs.nixlore.dev>
In-Reply-To: <290455.rc1527125282@nixpkgs.nixlore.dev>
References: <290455@nixpkgs.nixlore.dev> <290455.rc1527125282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290455#discussion_r1527196778
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelife-label-printer/package.nix b/pkgs/by-name/la/labelife-label-printer/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    url = "https://oss.saas.aimocloud.com/saas/Lablife/bag/LabelPrinter-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-twnIFMBMyEM3xGlsuk3763C3emz3mgpEnlfvnL0XRWw=";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [ cups ];
> +
> +  installPhase =

Thanks for spotting this, I don't think it affects the wider build process specifically here, but there's no harm in explicitness. Applied in a00854bc080107ed3d042e9991bfc6f1f3097647.
