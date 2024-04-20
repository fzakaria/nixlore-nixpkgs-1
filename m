From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-activewindow: init at 1.0.1
Date: Sat, 20 Apr 2024 15:18:22 +0000
Message-ID: <305404.rc1573315721@nixpkgs.nixlore.dev>
In-Reply-To: <305404.patch.72c2b8bc87bb@nixpkgs.nixlore.dev>
References: <305404@nixpkgs.nixlore.dev> <305404.patch.72c2b8bc87bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305404#discussion_r1573315721
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-activewindow/package.nix b/pkgs/by-name/hy/hyprland-activewindow/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "hyprland-activewindow";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "FieldOfClay";
> +    repo = pname;

```suggestion
    repo = "hyprland-activewindow";
```
Avoid `repo = pname`
