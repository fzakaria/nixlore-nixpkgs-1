From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 16:15:56 +0000
Message-ID: <347797.rc1876273349@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.35af73d1d942@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.35af73d1d942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1876273349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vpp.nix b/nixos/tests/vpp.nix
> @@ -0,0 +1,135 @@
> [...]
> +              set int state vlan1 up
> +              set int state vlan2 up
> +              set int ip addr vlan1 fd01::1/64
> +              set int ip addr vlan2 fd02::1/64
> +            '';
> +          };
> +
> +          environment.systemPackages = with pkgs; [ vpp ];

Maybe the module should set this instead?
