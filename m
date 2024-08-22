From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.dbus: init at 0.10.0
Date: Thu, 22 Aug 2024 09:37:08 +0000
Message-ID: <333053.rc1726713068@nixpkgs.nixlore.dev>
In-Reply-To: <333053.patch.0aeeca6ba2bc@nixpkgs.nixlore.dev>
References: <333053@nixpkgs.nixlore.dev> <333053.patch.0aeeca6ba2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333053#discussion_r1726713068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/dbus.nix b/pkgs/shells/nushell/plugins/dbus.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dbus,
> +}:
> +let
> +  version = "0.9.0";
> +in
> +rustPlatform.buildRustPackage {
> +  inherit version;
> +  pname = "nu-plugin-dbus";

```suggestion
}:

rustPlatform.buildRustPackage rec {
  pname = "nu-plugin-dbus";
  version = "0.9.0";
```
