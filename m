From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: init at 2023_11_10
Date: Fri, 17 Nov 2023 20:01:35 +0000
Message-ID: <265409.rc1397820792@nixpkgs.nixlore.dev>
In-Reply-To: <265409.rc1391693282@nixpkgs.nixlore.dev>
References: <265409@nixpkgs.nixlore.dev> <265409.rc1391693282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265409#discussion_r1397820792
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passt/package.nix b/pkgs/by-name/pa/passt/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "0.2023_10_04";
> +  src = fetchgit {
> +    url = "https://passt.top/passt";
> +    rev = "f851084c96e0a932e51c15ad9551e2cd85362147";
> +  };
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [];
> +  installPhase = ''

In particular, the `runHook postInstall` should not be optional :)
