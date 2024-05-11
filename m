From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wivrn: init at 0.15
Date: Sat, 11 May 2024 15:03:04 +0000
Message-ID: <299830.rc1597461840@nixpkgs.nixlore.dev>
In-Reply-To: <299830.r2051218692@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev> <299830.r2051218692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830#discussion_r1597461840
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  monadoSrc = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "monado";
> +    repo = "monado";
> +    # Version stated in CMakeList for WiVRn 0.14.1
> +    rev = "ffb71af26f8349952f5f820c268ee4774613e200";
> +    hash = "sha256-+RTHS9ShicuzhiAVAXf38V6k4SVr+Bc2xUjpRWZoB0c=";
> +  };

Any reason why you can't just depend o monado, or use the monado derivation's `src` attribute?
