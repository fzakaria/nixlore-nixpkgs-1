From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pakku: init at 1.2.1
Date: Mon, 30 Jun 2025 15:46:57 +0000
Message-ID: <421153.rc2175396678@nixpkgs.nixlore.dev>
In-Reply-To: <421153.rc2174169123@nixpkgs.nixlore.dev>
References: <421153@nixpkgs.nixlore.dev> <421153.rc2174169123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421153#discussion_r2175396678
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  gradleBuildTask = "jvmJar";
> +
> +  nativeBuildInputs = [
> +    gradle
> +    makeWrapper
> +    installShellFiles
> +  ];

Could you please provide more information? It’s working fine on my end.
https://github.com/Moraxyc/nixpkgs/commit/4fad83329b4c6c465f033b5ba7381c6a2c4211c6
https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/15977459762
