From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-dock-hyprland: 0.1.8 -> 0.1.9
Date: Thu, 06 Jun 2024 15:02:37 +0000
Message-ID: <316847.rc1629717207@nixpkgs.nixlore.dev>
In-Reply-To: <316847.patch.43212c704a0c@nixpkgs.nixlore.dev>
References: <316847@nixpkgs.nixlore.dev> <316847.patch.43212c704a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316847#discussion_r1629717207
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-dock-hyprland/default.nix b/pkgs/applications/misc/nwg-dock-hyprland/default.nix
> @@ -8,28 +8,34 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "nwg-piotr";
> -    repo = pname;
> +    repo = "nwg-dock-hyprland";
>      rev = "v${version}";
> -    sha256 = "sha256-cdNxaOnm98RcPG2o0GaBETpd+Zo2nlgrFv+2PiHOwUI=";
> +    sha256 = "sha256-pzOdWv98tHZg6Xn58z5DlM1H0IOQ+ohfXEZRLZr8mz0=";

```suggestion
    hash = "sha256-pzOdWv98tHZg6Xn58z5DlM1H0IOQ+ohfXEZRLZr8mz0=";
```
