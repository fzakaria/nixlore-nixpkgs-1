From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: init at 0.2.1
Date: Thu, 10 Apr 2025 15:25:46 +0000
Message-ID: <396518.rc2037682067@nixpkgs.nixlore.dev>
In-Reply-To: <396518.rc2036381146@nixpkgs.nixlore.dev>
References: <396518@nixpkgs.nixlore.dev> <396518.rc2036381146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396518#discussion_r2037682067
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "--push-state"
> +    "--no-as-needed"
> +    "-lEGL"
> +    "-lvulkan"
> +    "-lwayland-client"
> +    "-lxkbcommon"
> +    "--pop-state"
> +  ];

applied
