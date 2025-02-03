From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland-workspaces-tui: init at 1.0.2
Date: Mon, 03 Feb 2025 18:05:33 +0000
Message-ID: <379141.rc1939813900@nixpkgs.nixlore.dev>
In-Reply-To: <379141.patch.9de20808ad57@nixpkgs.nixlore.dev>
References: <379141@nixpkgs.nixlore.dev> <379141.patch.9de20808ad57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379141#discussion_r1939813900
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix b/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "hyprland-workspaces-tui-${version}";
> +  version = "1.0.2";
> +  src = fetchFromGitHub {
> +    owner = "Levizor";
> +    repo = "hyprland-workspaces-tui";
> +    rev = "9eff75a4431193d1ebeb2e23bdefcd2dbcaa7666";
> +    sha256 = "sha256-3QmqoyWmtC4ps8dtIWEoLjzdzKAXOujyz+GgOlo172Q=";

```suggestion
    hash = "sha256-3QmqoyWmtC4ps8dtIWEoLjzdzKAXOujyz+GgOlo172Q=";
```
https://github.com/NixOS/nixpkgs/issues/325892
