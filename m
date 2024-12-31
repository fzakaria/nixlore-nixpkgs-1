From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restate: init at 1.1.6
Date: Tue, 31 Dec 2024 15:11:21 +0000
Message-ID: <367466.rc1900156950@nixpkgs.nixlore.dev>
In-Reply-To: <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
References: <367466@nixpkgs.nixlore.dev> <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367466#discussion_r1900156950
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    hash = "sha256-uDNPIL9Ox5rwWVzqWe74elHPGy6lSvWR1S7HsY6ATjc=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-z7VAKU4bi6pX2z4jCKWDfQt8FFLN7ugnW2LOy6IHz/w=";
> +
> +  env = {
> +    PROTOC = "${protobuf}/bin/protoc";

```suggestion
    PROTOC = lib.getExe protobuf;
```
