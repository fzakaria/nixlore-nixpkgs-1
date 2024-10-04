From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nscncd: 1.4.1-unstable-2024-04-10 -> 1.4.1-unstable-2024-10-03
Date: Fri, 04 Oct 2024 11:39:32 +0000
Message-ID: <346366.rc1787588412@nixpkgs.nixlore.dev>
In-Reply-To: <346366.rc1787490148@nixpkgs.nixlore.dev>
References: <346366@nixpkgs.nixlore.dev> <346366.rc1787490148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346366#discussion_r1787588412
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nsncd/default.nix b/pkgs/os-specific/linux/nsncd/default.nix
> @@ -39,5 +39,6 @@ rustPlatform.buildRustPackage {
>      ];
>      # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
>      broken = stdenv.hostPlatform.isDarwin;
> +    updateScript = nix-update-script { };

:facepalm: good catch!
