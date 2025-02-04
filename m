From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland-workspaces-tui: init at 1.0.2
Date: Tue, 04 Feb 2025 01:26:00 +0000
Message-ID: <379141.rc1940353039@nixpkgs.nixlore.dev>
In-Reply-To: <379141.patch.9de20808ad57@nixpkgs.nixlore.dev>
References: <379141@nixpkgs.nixlore.dev> <379141.patch.9de20808ad57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379141#discussion_r1940353039
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix b/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchFromGitHub,
> +  makeWrapper,
> +  hyprland-workspaces,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "hyprland-workspaces-tui";
> +  version = "1.0.2";
> +  src = fetchFromGitHub {

```suggestion

  src = fetchFromGitHub {
```
