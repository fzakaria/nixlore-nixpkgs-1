From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-diode: init at 1.19.2
Date: Wed, 21 Oct 2026 16:24:03 +0000
Message-ID: <374361.rc4339228446@nixpkgs.nixlore.dev>
In-Reply-To: <374361@nixpkgs.nixlore.dev>
References: <374361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374361#discussion_r4339228446
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-diode-plugin/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-diode-plugin/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  pythonImportsCheck = [ "netbox_diode_plugin" ];
> +
> +  passthru.pluginName = "netbox_diode_plugin";
> +
> +  meta = {
> +    description = "NetBox plugin for NetBox for Diode";
> +    homepage = "https://netboxlabs.com/docs/diode/";

```suggestion
    description = "NetBox Diode plugin is a required component of the Diode ingestion service;
    homepage = "https://github.com/netboxlabs/diode-netbox-plugin";
```
