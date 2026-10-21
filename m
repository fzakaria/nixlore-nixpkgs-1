From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-diode: init at 1.19.2
Date: Wed, 21 Oct 2026 17:42:39 +0000
Message-ID: <374361.rc4340021709@nixpkgs.nixlore.dev>
In-Reply-To: <374361@nixpkgs.nixlore.dev>
References: <374361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374361#discussion_r4340021709
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-diode-plugin/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-diode-plugin/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  certifi,
> +  grpcio,
> +  protobuf,
> +  python,
> +  netbox,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "netbox-diode-plugin";

```suggestion
  pname = "netboxlabs-diode-netbox-plugin";
```

From build error:
> No package metadata was found for netbox-diode-plugin
> This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
