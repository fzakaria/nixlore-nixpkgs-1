From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpy-cli: init at 1.1.0
Date: Wed, 27 Mar 2024 10:50:34 +0000
Message-ID: <291422.rc1540874378@nixpkgs.nixlore.dev>
In-Reply-To: <291422.rc1540818444@nixpkgs.nixlore.dev>
References: <291422@nixpkgs.nixlore.dev> <291422.rc1540818444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291422#discussion_r1540874378
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httpy-cli/package.nix b/pkgs/by-name/ht/httpy-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Modern, user-friendly, programmable command-line HTTP client for the API";
> +    homepage = "https://github.com/knid/httpy";
> +    license = licenses.mit;
> +    mainProgram = "httpy";
> +    maintainers = with maintainers; [ eymeric ];

Oh... sorry about that. The confusing part is that your Nix contributor pseudo is different from your Github account. All good anyway!
