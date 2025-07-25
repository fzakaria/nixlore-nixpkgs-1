From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-core-utils: init at 5.14.1
Date: Fri, 25 Jul 2025 06:36:17 +0000
Message-ID: <400366.rc2230274469@nixpkgs.nixlore.dev>
In-Reply-To: <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
References: <400366@nixpkgs.nixlore.dev> <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400366#discussion_r2230274469
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/git-node";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    inherit (finalAttrs.src.meta) homepage;

Please spell it out explicitly
