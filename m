From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: init at unstable-2024-02-03
Date: Tue, 06 Feb 2024 09:51:17 +0000
Message-ID: <286129.rc1479495948@nixpkgs.nixlore.dev>
In-Reply-To: <286129.patch.f86ac9b06a28@nixpkgs.nixlore.dev>
References: <286129@nixpkgs.nixlore.dev> <286129.patch.f86ac9b06a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286129#discussion_r1479495948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -0,0 +1,214 @@
> [...]
> +    cargoHash = "sha256-dDyiptG9TKes+fXx2atwx697SWH7Rltx6xVubtTn7FM=";
> +    cargoBuildFlags = [ "--package" "flutter_rust_bridge_codegen" ];
> +    doCheck = false;
> +  };
> +
> +in flutter313.buildFlutterApplication rec {
> +  pname = "rustdesk";
> +  version = "unstable-2024-02-03";

```suggestion
  version = "1.2.3-unstable-2024-02-03";
```
According to the contributing guide we should do this
