From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.netbox-floorplan-plugin: init at 0.6.0
Date: Tue, 31 Dec 2024 21:45:25 +0000
Message-ID: <367107.rc1900275192@nixpkgs.nixlore.dev>
In-Reply-To: <367107.patch.c3723a32318a@nixpkgs.nixlore.dev>
References: <367107@nixpkgs.nixlore.dev> <367107.patch.c3723a32318a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367107#discussion_r1900275192
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix b/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
> +  '';
> +
> +  pythonImportsCheck = [ "netbox_floorplan" ];
> +
> +  meta = with lib; {
> +    description = "A netbox plugin providing floorplan mapping capability for locations and sites";
> +    homepage = "https://github.com/netbox-community/netbox-floorplan-plugin";

```suggestion
    homepage = "https://github.com/netbox-community/netbox-floorplan-plugin";
    changelog = "https://github.com/netbox-community/netbox-floorplan-plugin/releases/tag/${src.rev}";
```
