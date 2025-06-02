From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 02 Jun 2025 13:01:34 +0000
Message-ID: <410533.rc2121089087@nixpkgs.nixlore.dev>
In-Reply-To: <410533.patch.8a2252d91197@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.patch.8a2252d91197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2121089087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/librenms.nix b/nixos/tests/librenms.nix
> @@ -16,6 +21,10 @@ in
>        jq
>      ];
>  
> +    networking.firewall.allowedUDPPorts = [
> +      514

Should we add an option to automatically open that port?
