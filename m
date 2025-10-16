From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-wayland-extra: init at 0.7.0, python3Packages.streamcontroller-streamdeck: init at 0.1.5, Streamcontroller: 1.5.0-beta.8 -> 1.5.0-beta.12
Date: Thu, 16 Oct 2025 21:40:11 +0000
Message-ID: <416567.rc2437531803@nixpkgs.nixlore.dev>
In-Reply-To: <416567.rc2434188366@nixpkgs.nixlore.dev>
References: <416567@nixpkgs.nixlore.dev> <416567.rc2434188366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416567#discussion_r2437531803
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix b/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  replaceVars,
> +  pkgs,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "streamcontroller_streamdeck";
> +  version = "0.1.5";
> +  format = "setuptools";

Done, also added `build-system = [ setuptools ];`
