From: "j-pap" <j-pap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] framework-plymouth: init at 0-unstable-2021-12-20
Date: Sun, 06 Apr 2025 05:45:11 +0000
Message-ID: <396483.rc2030045360@nixpkgs.nixlore.dev>
In-Reply-To: <396483.rc2030043001@nixpkgs.nixlore.dev>
References: <396483@nixpkgs.nixlore.dev> <396483.rc2030043001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396483#discussion_r2030045360
X-GitHub-Login: j-pap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-plymouth/package.nix b/pkgs/by-name/fr/framework-plymouth/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-TuD+qHQ6+csK33oCYKfWRtpqH6AmYqvZkli0PtFm8+8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    imagemagick
> +  ];
> +
> +  installPhase = ''

Yeah, that's a good point. I'll look into splitting that out into the buildPhase.
