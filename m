From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 13:43:41 +0000
Message-ID: <386013.rc1976417279@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.5da710d274e7@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.5da710d274e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976417279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -0,0 +1,283 @@
> [...]
> +        description = ''
> +          Configuration of Glitchtip. See <https://glitchtip.com/documentation/install#configuration> for more information.
> +        '';
> +        default = { };
> +        example = {
> +          SECRET_KEY = "changeme";
> +          GLITCHTIP_DOMAIN = "https://glitchtip.example.com";
> +          DATABASE_URL = "postgres://postgres:postgres@postgres/postgres";

We should provide the socket authentication as an example as that is the most common and easiest way to deploy things on NixOS
