From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox-reorder-rack: init at 1.0.0
Date: Wed, 05 Jun 2024 15:01:04 +0000
Message-ID: <311657.rc1627955429@nixpkgs.nixlore.dev>
In-Reply-To: <311657.patch.cf15b1f6e9d1@nixpkgs.nixlore.dev>
References: <311657@nixpkgs.nixlore.dev> <311657.patch.cf15b1f6e9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311657#discussion_r1627955429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/generic.nix b/pkgs/servers/web-apps/netbox/generic.nix
> @@ -92,6 +92,7 @@
>        '';
>  
>        passthru = {
> +        inherit (python3) pythonVersion;

```suggestion
        python = python3;
```
probably better to just passthru python
