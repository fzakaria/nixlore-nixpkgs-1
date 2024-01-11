From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard-rs: init at 0.8.0-unstable-2023-11-27
Date: Thu, 11 Jan 2024 12:31:36 +0000
Message-ID: <280271.rc1448784448@nixpkgs.nixlore.dev>
In-Reply-To: <280271.patch.37130e805d9e@nixpkgs.nixlore.dev>
References: <280271@nixpkgs.nixlore.dev> <280271.patch.37130e805d9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280271#discussion_r1448784448
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-clipboard-rs/package.nix b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +, rustPlatform
> +, fetchFromGitHub
> +, wayland
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "wl-clipboard-rs";
> +  version = "unstable-2023-11-27";

Packaging the unstable currently because the latest release `v0.8.0` does not have a `Cargo.lock` file yet.
