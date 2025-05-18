From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: init at 0.11.3
Date: Sun, 18 May 2025 03:44:19 +0000
Message-ID: <405945.rc2094345600@nixpkgs.nixlore.dev>
In-Reply-To: <405945.patch.bb1101507aae@nixpkgs.nixlore.dev>
References: <405945@nixpkgs.nixlore.dev> <405945.patch.bb1101507aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405945#discussion_r2094345600
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  buildInputs =
> +    lib.optionals withPodman [
> +      podman
> +    ]
> +    ++ lib.optionals withDocker [
> +      docker
> +    ];

Is this enough and you don't have to add them to PATH of wrapper?
