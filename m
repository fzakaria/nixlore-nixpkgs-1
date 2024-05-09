From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liboqs: 0.8.0 -> 0.10.0, migrate to by name
Date: Thu, 09 May 2024 14:22:31 +0000
Message-ID: <310224.rc1595521861@nixpkgs.nixlore.dev>
In-Reply-To: <310224.rc1595464282@nixpkgs.nixlore.dev>
References: <310224@nixpkgs.nixlore.dev> <310224.rc1595464282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310224#discussion_r1595521861
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liboqs/package.nix b/pkgs/by-name/li/liboqs/package.nix
> @@ -3,24 +3,35 @@
> [...]
> +      url = "https://github.com/open-quantum-safe/liboqs/commit/f0e6b8646c5eae0e8052d029079ed3efa498f220.patch";
> +      hash = "sha256-tDfWzcDnFGikzq2ADEWiUgcUt1NSLWQ9/HVWA3rKuzc=";
> +      revert = true;
> +    })
> +  ];
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [ cmake ninja ];

The README showcase build with ninja: https://github.com/open-quantum-safe/liboqs?tab=readme-ov-file#linux-and-mac
