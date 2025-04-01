From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocle: init at 0.8.0
Date: Tue, 01 Apr 2025 21:15:02 +0000
Message-ID: <395071.rc2023687494@nixpkgs.nixlore.dev>
In-Reply-To: <395071.patch.3086bb9365b4@nixpkgs.nixlore.dev>
References: <395071@nixpkgs.nixlore.dev> <395071.patch.3086bb9365b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395071#discussion_r2023687494
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "bgpkit";
> +    repo = "monocle";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-vpGCYU/vW4cQFuAWxa+ZkuKLB4NSs5tPW2iWVE8iPAk=";
> +  };
> +

add versionCheckHook and nix-update-script
