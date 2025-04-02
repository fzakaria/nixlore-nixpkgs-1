From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.emojis: init at 0.7.0
Date: Wed, 02 Apr 2025 12:40:05 +0000
Message-ID: <390828.rc2024743246@nixpkgs.nixlore.dev>
In-Reply-To: <390828.rc2024477757@nixpkgs.nixlore.dev>
References: <390828@nixpkgs.nixlore.dev> <390828.rc2024477757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390828#discussion_r2024743246
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +buildPythonPackage {
> +  pname = "emojis";
> +  inherit version;
> +  pyproject = true;
> +
> +  build-system = [ setuptools ];
> +
> +  disabled = pythonOlder "3.4";

You can just drop the line, the package seems to be supported for all python releases we ship (and then some)
