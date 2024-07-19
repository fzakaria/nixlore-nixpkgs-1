From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: support aquacell component
Date: Fri, 19 Jul 2024 01:42:37 +0000
Message-ID: <327185.rc1683661659@nixpkgs.nixlore.dev>
In-Reply-To: <327185.patch.e649bb884f95@nixpkgs.nixlore.dev>
References: <327185@nixpkgs.nixlore.dev> <327185.patch.e649bb884f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327185#discussion_r1683661659
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioaquacell/default.nix b/pkgs/development/python-modules/aioaquacell/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pythonImportsCheck = [ "aioaquacell" ];
> +
> +  doCheck = false;
> +
> +  meta = {
> +    changelog = "https://github.com/SonnenladenGmbH/APsystems-EZ1-API/releases/tag/${version}";
> +    description = "Streamlined interface for interacting with the local API of APsystems EZ1 Microinverters.";
> +    homepage = "https://github.com/SonnenladenGmbH/APsystems-EZ1-API";

https://github.com/Jordi1990/aioaquacell
