From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] voicevox: 0.23.0 -> 0.24.1; voicevox-engine: 0.23.0 -> 0.24.0; voicevox-core: 0.15.7 -> 0.15.8; python313Packages.kanalizer: init at 0.1.1
Date: Thu, 03 Jul 2025 13:35:03 +0000
Message-ID: <420296.rc2182816812@nixpkgs.nixlore.dev>
In-Reply-To: <420296.patch.fad46aabd67e@nixpkgs.nixlore.dev>
References: <420296@nixpkgs.nixlore.dev> <420296.patch.fad46aabd67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420296#discussion_r2182816812
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kanalizer/default.nix b/pkgs/development/python-modules/kanalizer/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  rustPlatform,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "kanalizer";
> +  version = "0.1.1";
> +

```suggestion
  pyproject = false;  # Built with cargo / maturin

```
