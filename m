From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Wed, 07 Aug 2024 07:44:27 +0000
Message-ID: <323927.rc1706540092@nixpkgs.nixlore.dev>
In-Reply-To: <323927.rc1706388836@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.rc1706388836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1706540092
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

The parens would make more sense if there was something that'd be escaping the `with` clause otherwise (see `nativeCheckInputs` for example)
