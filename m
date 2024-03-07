From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dnsproxy: init module
Date: Thu, 07 Mar 2024 20:24:59 +0000
Message-ID: <288033.rc1516776026@nixpkgs.nixlore.dev>
In-Reply-To: <288033.patch.9b7e02dd4b8a@nixpkgs.nixlore.dev>
References: <288033@nixpkgs.nixlore.dev> <288033.patch.9b7e02dd4b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288033#discussion_r1516776026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsproxy.nix b/nixos/modules/services/networking/dnsproxy.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +  options.services.dnsproxy = {
> +
> +    enable = mkEnableOption (lib.mdDoc "dnsproxy");
> +
> +    package = mkPackageOption pkgs "dnsproxy" {
> +      example = "dnsproxy-unstable";
> +    };

```suggestion
    package = mkPackageOption pkgs "dnsproxy" { };
```
that package doesn't exist and we shouldn't advertise it then
