From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Wed, 07 Aug 2024 06:44:41 +0000
Message-ID: <323927.rc1706467251@nixpkgs.nixlore.dev>
In-Reply-To: <323927.rc1706388836@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.rc1706388836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1706467251
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider/package.nix b/pkgs/by-name/ai/aider/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    pyyaml
> +    rich
> +    scipy
> +    sounddevice
> +    soundfile
> +    streamlit
> +    watchdog
> +  ];

the parens around the with expr are unnecessary (and would probably fail the CI?)
