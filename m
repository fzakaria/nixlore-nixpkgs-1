From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syshud: init at 0-unstable-2024-06-20
Date: Mon, 10 Jun 2024 15:14:35 +0000
Message-ID: <318440.rc1633426306@nixpkgs.nixlore.dev>
In-Reply-To: <318440@nixpkgs.nixlore.dev>
References: <318440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318440#discussion_r1633426306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysvol/package.nix b/pkgs/by-name/sy/sysvol/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version" "branch" ];
> +  };
> +
> +  meta = {
> +    description = "A basic GTK4 volume indicator";

The `A` should be dropped.
