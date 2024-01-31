From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprprop: init at 1.0-20230314
Date: Wed, 31 Jan 2024 23:43:23 +0000
Message-ID: <278114.rc1473621961@nixpkgs.nixlore.dev>
In-Reply-To: <278114.patch.0e599cff3188@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev> <278114.patch.0e599cff3188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114#discussion_r1473621961
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprprop/package.nix b/pkgs/by-name/hy/hyprprop/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +, stdenv
> +, hyprland
> +, hyprevents
> +, bash
> +}:
> +
> +stdenv.mkDerivation {
> +  # pkill is a dependency here.. but its in PATH and its hyprevents (not hyprprop) that needs to access it...

```suggestion
```
Not sure if we need to wrap [`procps`](https://gitlab.com/procps-ng/procps) for both. Can someone else chime in?
