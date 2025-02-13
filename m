From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo: init at 4.64
Date: Thu, 13 Feb 2025 03:59:52 +0000
Message-ID: <381582.rc1953768604@nixpkgs.nixlore.dev>
In-Reply-To: <381582.rc1953749987@nixpkgs.nixlore.dev>
References: <381582@nixpkgs.nixlore.dev> <381582.rc1953749987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381582#discussion_r1953768604
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      ${jre8}/bin/java -jar ../lib/E-IMZO.jar
> +    fi
> +
> +    exit 0
> +  '';
> +
> +in
> +stdenv.mkDerivation rec {

Hopefully, I found what you were mentioning if I'm not mistaken:
https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370
