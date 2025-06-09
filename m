From: "TheRobot2105" <TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Mon, 09 Jun 2025 08:28:14 +0000
Message-ID: <415035.rc2135283983@nixpkgs.nixlore.dev>
In-Reply-To: <415035.rc2134822419@nixpkgs.nixlore.dev>
References: <415035@nixpkgs.nixlore.dev> <415035.rc2134822419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415035#discussion_r2135283983
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fetchFromGitHub,
> +  libpulseaudio,
> +  libappindicator,
> +  gobject-introspection,
> +  gtk3,
> +
> +}:
> +python3Packages.buildPythonApplication rec {

I tried using `finalAttrs`, but it throws this error: `error: expected a set but found a function`.
I also looked at some other Packages that use `python3Packages.buildPythonApplication` and i only found ones that use `rec`.
Do you know why this error happens?
