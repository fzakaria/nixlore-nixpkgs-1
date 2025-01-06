From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve: init at 0.6.1-unstable-2025-01-06
Date: Mon, 06 Jan 2025 16:50:01 +0000
Message-ID: <331070.rc1904393611@nixpkgs.nixlore.dev>
In-Reply-To: <331070.rc1894040364@nixpkgs.nixlore.dev>
References: <331070@nixpkgs.nixlore.dev> <331070.rc1894040364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331070#discussion_r1904393611
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve/package.nix b/pkgs/by-name/si/sieve/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    mainProgram = "sieve";
> +    maintainers = with lib.maintainers; [ fugi ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];

That would indeed be better, thanks!
