From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0 -> 2.0.0-unstable-2024-09-29
Date: Mon, 30 Sep 2024 21:48:08 +0000
Message-ID: <283813.rc1781787145@nixpkgs.nixlore.dev>
In-Reply-To: <283813.patch.9ed5dad1e514@nixpkgs.nixlore.dev>
References: <283813@nixpkgs.nixlore.dev> <283813.patch.9ed5dad1e514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283813#discussion_r1781787145
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    description = "PDF viewer designed for research papers and technical books";
> +    mainProgram = "sioyek";
> +    changelog = "https://github.com/ahrm/sioyek/releases/tag/v${finalAttrs.version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [
> +      podocarp
> +      xyven1
> +    ];

Feel free to add me as maintainer (`lib.maintainers.stephen-huan`).
