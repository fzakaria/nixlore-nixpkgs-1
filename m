From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpy-cli: init at 1.1.0
Date: Wed, 27 Mar 2024 08:25:33 +0000
Message-ID: <291422.rc1540653347@nixpkgs.nixlore.dev>
In-Reply-To: <291422.patch.2ef96f0ba025@nixpkgs.nixlore.dev>
References: <291422@nixpkgs.nixlore.dev> <291422.patch.2ef96f0ba025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291422#discussion_r1540653347
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httpy-cli/package.nix b/pkgs/by-name/ht/httpy-cli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    requests
> +    pygments
> +    colorama
> +    urllib3
> +  ];
> +
> +  meta = with lib; {

Missing `meta.mainProgram`.
