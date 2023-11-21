From: "nyawox" <nyawox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.tapo: init at 2.11.0 python3Packages.plugp100: init at 3.13.1
Date: Tue, 21 Nov 2023 09:25:56 +0000
Message-ID: <268729.rc1400267732@nixpkgs.nixlore.dev>
In-Reply-To: <268729.rc1399382028@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev> <268729.rc1399382028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729#discussion_r1400267732
X-GitHub-Login: nyawox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plugp100/default.nix b/pkgs/development/python-modules/plugp100/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "plugp100";
> +    rev = version;
> +    hash = "sha256-83umSwYhhoZ5l1ShF+2HHTDGLicj2UVjCWHl9/MtUdU=";
> +  };
> +
> +  propagatedBuildInputs = [certifi jsons requests aiohttp semantic-version cryptography scapy];
> +
> +  doCheck = false;

Tried enabling tests, seems like it requires .local.devices.yml so I added a comment explaining it
