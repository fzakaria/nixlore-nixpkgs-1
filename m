From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 13 May 2025 10:32:46 +0000
Message-ID: <406725.rc2086489909@nixpkgs.nixlore.dev>
In-Reply-To: <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2086489909
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,83 @@
> [...]
> +        Use this option if you want to use a custom nordvpn package.
> +        Example custom nordvpn package for using an already downloaded .deb:
> +        https://gist.github.com/SanferDsouza/956b1842cb4636b649b9937c7f7e93ea
> +      '';
> +      example = ''
> +        pkgs.callPackage /home/user/mycustompkgs/custom-nordvpn.nix
> +      '';
> +    };

```suggestion
      package = lib.mkPackageOption pkgs "nordvpn" { };
```
