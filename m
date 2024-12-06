From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: init at 0.1.4
Date: Fri, 06 Dec 2024 14:29:58 +0000
Message-ID: <358856.rc1873429398@nixpkgs.nixlore.dev>
In-Reply-To: <358856.patch.5837cd48c2d5@nixpkgs.nixlore.dev>
References: <358856@nixpkgs.nixlore.dev> <358856.patch.5837cd48c2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358856#discussion_r1873429398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  withGoolm ? false,
> +}:
> +let
> +  version = "0.1.3";
> +in
> +buildGoModule rec {
> +  pname = "mautrix-slack";
> +  inherit version;

```suggestion
buildGoModule rec {
  pname = "mautrix-slack";
  version = "0.1.3";
```
