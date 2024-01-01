From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprprop: init at 1.0-20230314
Date: Mon, 01 Jan 2024 19:38:00 +0000
Message-ID: <278114.rc1439075790@nixpkgs.nixlore.dev>
In-Reply-To: <278114.r1799854526@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev> <278114.r1799854526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114#discussion_r1439075790
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/hyprprop/default.nix b/pkgs/tools/wayland/hyprprop/default.nix
> @@ -0,0 +1,41 @@
> +{ fetchgit, socat, jq, lib, makeWrapper, slurp, stdenv, hyprland, hyprevents, bash }:
> +
> +stdenv.mkDerivation rec {
> +  # pkill is a dependency here.. but its in PATH and its hyprevents (not hyprprop) that needs to access it...
> +  pname = "hyprprop";
> +  version = "1.0-20230314";

```suggestion
  version = "unstable-2023-03-14";
```
