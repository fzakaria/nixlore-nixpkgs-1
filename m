From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-interface-synchronization: init at 4.1.4
Date: Wed, 15 Jan 2025 21:02:26 +0000
Message-ID: <374138.rc1917331342@nixpkgs.nixlore.dev>
In-Reply-To: <374138.patch.03bab65ae5ae@nixpkgs.nixlore.dev>
References: <374138@nixpkgs.nixlore.dev> <374138.patch.03bab65ae5ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374138#discussion_r1917331342
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-interface-synchronization/default.nix b/pkgs/development/python-modules/netbox-interface-synchronization/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "netbox_interface_synchronization" ];
> +
> +  meta = {
> +    description = "Netbox plugin to compare and synchronize interfaces between devices and device types";
> +    homepage = "https://github.com/NetTech2001/netbox-interface-synchronization";
> +    changelog = "https://github.com/NetTech2001/netbox-interface-synchronization/releases/tag/${src.rev}";

```suggestion
    changelog = "https://github.com/NetTech2001/netbox-interface-synchronization/releases/tag/${src.tag}";
```
