From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.tapo: init at 2.11.0 python3Packages.plugp100: init at 3.13.1
Date: Mon, 20 Nov 2023 15:34:26 +0000
Message-ID: <268729.rc1399380242@nixpkgs.nixlore.dev>
In-Reply-To: <268729.patch.d0cf4be18bcb@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev> <268729.patch.d0cf4be18bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729#discussion_r1399380242
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plugp100/default.nix b/pkgs/development/python-modules/plugp100/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "petretiandrea";
> +    repo = "plugp100";
> +    rev = version;
> +    hash = "sha256-83umSwYhhoZ5l1ShF+2HHTDGLicj2UVjCWHl9/MtUdU=";
> +  };
> +
> +  propagatedBuildInputs = [certifi jsons requests aiohttp semantic-version cryptography scapy];

Please expand all lists to one item per line. This is more legible and easier to edit.

Applies to all other lists as well.
