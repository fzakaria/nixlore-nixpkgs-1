From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expresslrs-configurator: init at 1.7.11
Date: Tue, 19 Nov 2024 08:36:19 +0000
Message-ID: <337022.rc1847897035@nixpkgs.nixlore.dev>
In-Reply-To: <337022.r2444719924@nixpkgs.nixlore.dev>
References: <337022@nixpkgs.nixlore.dev> <337022.r2444719924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337022#discussion_r1847897035
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/expresslrs-configurator/default.nix b/pkgs/applications/science/robotics/expresslrs-configurator/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  makeWrapper,
> +  electron_27,
> +  libgcc,
> +  libstdcxx5,
> +  musl,
> +  libxc,
> +  libxkbcommon,
> +  alsaLib,

```suggestion
  alsa-lib,
```
