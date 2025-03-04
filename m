From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Tue, 04 Mar 2025 16:38:08 +0000
Message-ID: <381375.rc1979823570@nixpkgs.nixlore.dev>
In-Reply-To: <381375.patch.5acdacbfcf56@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev> <381375.patch.5acdacbfcf56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#discussion_r1979823570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dump1090-fa.nix b/nixos/modules/services/misc/dump1090-fa.nix
> @@ -0,0 +1,157 @@
> [...]
> +            "net"
> +            "mnt"
> +            "pid"
> +            "user"
> +            "uts"
> +          ]);
> +        CapabilityBoundingSet = [
> +          "~CAP_AUDIT_CONTROL"

Please use the higher level groups
