From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Tue, 25 Feb 2025 19:30:11 +0000
Message-ID: <380683.rc1970407726@nixpkgs.nixlore.dev>
In-Reply-To: <380683.rc1970405225@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev> <380683.rc1970405225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#discussion_r1970407726
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
> @@ -7,6 +7,7 @@
>  # ordering should match defaultNativeBuildInputs
>  
>  {
> +  no-broken-symlinks = import ./no-broken-symlinks.nix { inherit stdenv lib pkgs; };

Okay - I saw `# ordering should match defaultNativeBuildInputs` a few lines above it, so I wasn't sure.

Should I amend that commit to remove that change, or add yet another commit?
