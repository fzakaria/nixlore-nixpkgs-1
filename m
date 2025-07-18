From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Fri, 18 Jul 2025 18:07:26 +0000
Message-ID: <422479.rc2216625897@nixpkgs.nixlore.dev>
In-Reply-To: <422479.rc2215881078@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev> <422479.rc2215881078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#discussion_r2216625897
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miraie-ac/default.nix b/pkgs/development/python-modules/miraie-ac/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  build-system = [ poetry-core ];
> +
> +  dependencies = [
> +    aiomqtt
> +    aiohttp
> +    certifi
> +  ];

Let the import be that. I don't think we need to come up with custom test code downstream.
