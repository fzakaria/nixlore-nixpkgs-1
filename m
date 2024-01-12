From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: init at 20.6.1
Date: Fri, 12 Jan 2024 08:57:00 +0000
Message-ID: <275926.rc1450081017@nixpkgs.nixlore.dev>
In-Reply-To: <275926@nixpkgs.nixlore.dev>
References: <275926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275926#discussion_r1450081017
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/alvr.nix b/nixos/modules/programs/alvr.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +      package = mkPackageOption pkgs "alvr" { };
> +
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''
> +          Open the default ports in the firewall for the ALVR server.

nit:

```suggestion
          Whether to open the default ports in the firewall for the ALVR server.
```
