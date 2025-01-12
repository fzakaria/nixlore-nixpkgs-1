From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.netbox-floorplan-plugin: init at 0.6.0
Date: Sun, 12 Jan 2025 16:15:38 +0000
Message-ID: <367107.rc1912485208@nixpkgs.nixlore.dev>
In-Reply-To: <367107.patch.c3723a32318a@nixpkgs.nixlore.dev>
References: <367107@nixpkgs.nixlore.dev> <367107.patch.c3723a32318a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367107#discussion_r1912485208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix b/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  preFixup = ''
> +    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
> +  '';
> +
> +  pythonImportsCheck = [ "netbox_floorplan" ];
> +
> +  meta = with lib; {
> +    description = "A netbox plugin providing floorplan mapping capability for locations and sites.";

```suggestion
    description = "Netbox plugin providing floorplan mapping capability for locations and sites";
```
