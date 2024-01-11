From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard-rs: init at 0.8.0-unstable-2023-11-27
Date: Thu, 11 Jan 2024 12:38:04 +0000
Message-ID: <280271.rc1448797177@nixpkgs.nixlore.dev>
In-Reply-To: <280271.rc1448784448@nixpkgs.nixlore.dev>
References: <280271@nixpkgs.nixlore.dev> <280271.rc1448784448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280271#discussion_r1448797177
X-GitHub-Login: OPNA2608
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

https://github.com/NixOS/nixpkgs/tree/c34f9cf3abfb5183a43c2a0a86339af41cd2f391/pkgs#package-naming

> - The version attribute must start with a digit e.g`"0.3.1rc2".
> 
> - If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.

```suggestion
  version = "0.8.0-unstable-2023-11-27";
```
