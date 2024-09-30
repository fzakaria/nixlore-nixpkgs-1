From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.cyber-toolnix: add module
Date: Mon, 30 Sep 2024 08:50:46 +0000
Message-ID: <345300.rc1780687394@nixpkgs.nixlore.dev>
In-Reply-To: <345300.rc1780667958@nixpkgs.nixlore.dev>
References: <345300@nixpkgs.nixlore.dev> <345300.rc1780667958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345300#discussion_r1780687394
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/cyber-toolnix/default.nix b/nixos/modules/security/cyber-toolnix/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    forensic = import ./roles/forensic.nix { inherit pkgs; };
> +    malware = import ./roles/malware.nix { inherit pkgs; };
> +    mobile = import ./roles/mobile.nix { inherit pkgs; };
> +    network = import ./roles/network.nix { inherit pkgs; };
> +    osint = import ./roles/osint.nix { inherit pkgs; };
> +    red = import ./roles/red.nix { inherit pkgs; };
> +    student = import ./roles/student.nix { inherit pkgs; };
> +    web = import ./roles/web.nix { inherit pkgs; };

Instead of roles we can set categories (i.e., nix-wireless, nix-networking, nix-recon, and so on). I am open to change that name. About `pentesting-tools`, yes, even if there are some tools (i.e., for the part of the defense) that I dont think can be under the "pentesting" terms, despite they are used in the cyber security context (for Blue Team part).
