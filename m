From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprprop: init at 1.0-20230314
Date: Mon, 01 Jan 2024 19:35:42 +0000
Message-ID: <278114.rc1439075671@nixpkgs.nixlore.dev>
In-Reply-To: <278114.r1799854526@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev> <278114.r1799854526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114#discussion_r1439075671
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/hyprevents/default.nix b/pkgs/tools/wayland/hyprevents/default.nix
> @@ -0,0 +1,40 @@
> +{ fetchgit, lib, makeWrapper, stdenv, hyprland, bash }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hyprevents";
> +  version = "1.0-20221209";

```suggestion
  version = "unstable-2022-12-09";
```
