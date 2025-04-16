From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aonsoku: 0.8.3 -> 0.9.1
Date: Wed, 16 Apr 2025 22:06:46 +0000
Message-ID: <398721.rc2047834807@nixpkgs.nixlore.dev>
In-Reply-To: <398721.patch.fc4e3c3a8736@nixpkgs.nixlore.dev>
References: <398721@nixpkgs.nixlore.dev> <398721.patch.fc4e3c3a8736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398721#discussion_r2047834807
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
> @@ -2,14 +2,11 @@
> [...]
>    fetchFromGitHub,
>    rustPlatform,
> -
>    cargo-tauri,
>    nodejs,
> -  pnpm,
> -
> +  pnpm_8,

Can you add a comment explaining why we pin `pnpm` to `pnpm_8` here please?
