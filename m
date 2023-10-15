From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Sun, 15 Oct 2023 04:14:11 +0000
Message-ID: <261138.rc1359756410@nixpkgs.nixlore.dev>
In-Reply-To: <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1359756410
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lager/package.nix b/pkgs/by-name/la/lager/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-Dlager_BUILD_EXAMPLES=OFF"
> +  ];
> +  propagatedBuildInputs = [
> +    boost
> +    cereal
> +    immer
> +    zug
> +  ];

Only
```
  nativeBuildInputs = [ cmake ];
  buildInputs = [ boost immer zug ];
```
Is required for build inputs
