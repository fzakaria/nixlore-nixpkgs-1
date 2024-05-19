From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llmx: init at 0.0.21a0
Date: Sun, 19 May 2024 18:19:40 +0000
Message-ID: <312953.rc1606079928@nixpkgs.nixlore.dev>
In-Reply-To: <312953.patch.37a42999fc81@nixpkgs.nixlore.dev>
References: <312953@nixpkgs.nixlore.dev> <312953.patch.37a42999fc81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312953#discussion_r1606079928
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llmx/default.nix b/pkgs/development/python-modules/llmx/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    cohere
> +    google-auth
> +    typer
> +    pyyaml
> +    setuptools
> +  ];
> +
> +  build-system = [ setuptools-scm ];

It's preferred to keep the inputs in logical order as they are used. You are free to do it the way you like but for reviewer is more convenient if the structure is similar to what is present.
