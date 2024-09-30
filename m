From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.cyber-toolnix: add module
Date: Mon, 30 Sep 2024 10:04:42 +0000
Message-ID: <345300.rc1780798638@nixpkgs.nixlore.dev>
In-Reply-To: <345300.rc1780667958@nixpkgs.nixlore.dev>
References: <345300@nixpkgs.nixlore.dev> <345300.rc1780667958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345300#discussion_r1780798638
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

No, but I can try to do that. I mentioned categories just as occurs in other pentesting distros as Kali Linux or BlackArch.
