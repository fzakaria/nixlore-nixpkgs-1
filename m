From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-dbus: init at 0.21.2
Date: Sun, 02 Mar 2025 11:10:42 +0000
Message-ID: <360047.rc1976600841@nixpkgs.nixlore.dev>
In-Reply-To: <360047.patch.25c633486e3a@nixpkgs.nixlore.dev>
References: <360047@nixpkgs.nixlore.dev> <360047.patch.25c633486e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360047#discussion_r1976600841
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotnet-dbus/package.nix b/pkgs/by-name/do/dotnet-dbus/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "dotnet-dbus";
> +  version = "0.21.2";
> +
> +  nugetName = "Tmds.DBus.Tool";
> +  nugetHash = "sha256-PUJ0hvKJT/gReWkiBffw8B/oSPG/rNXISidwEQF8uzA=";
> +
> +  meta = with lib; {
> +    description = "dotnet-dbus - Tmds.DBus tool for generating C# code from D-Bus XML interface descriptions";

```suggestion
    description = "Tool for generating C# code from D-Bus XML interface descriptions";
```
description must not repeat the package name.
