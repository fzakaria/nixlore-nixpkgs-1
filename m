From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misskey: init at 2024.5.0 & nixos/misskey: init module
Date: Mon, 29 Jul 2024 10:04:10 +0000
Message-ID: <319348.rc1694952392@nixpkgs.nixlore.dev>
In-Reply-To: <319348.patch.07e2bde82c0b@nixpkgs.nixlore.dev>
References: <319348@nixpkgs.nixlore.dev> <319348.patch.07e2bde82c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319348#discussion_r1694952392
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    nodejs
> +    pnpm.configHook
> +    makeWrapper
> +    python3
> +  ];
> +
> +  patches = [
> +    ./pnpm_version.patch

Could you add a comment here explaining the reason for the patch and if there is a point in time / a condition when it should be dropped ?
