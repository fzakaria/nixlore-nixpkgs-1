From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo: init at 4.64
Date: Sun, 16 Feb 2025 15:32:28 +0000
Message-ID: <381582.rc1957353193@nixpkgs.nixlore.dev>
In-Reply-To: <381582.rc1957233476@nixpkgs.nixlore.dev>
References: <381582@nixpkgs.nixlore.dev> <381582.rc1957233476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381582#discussion_r1957353193
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +      ${jre8}/bin/java -jar ../lib/E-IMZO.jar
> +    fi
> +
> +    exit 0
> +  '';
> +
> +in
> +stdenv.mkDerivation (finalAttrs: {

Done. Thanks!
