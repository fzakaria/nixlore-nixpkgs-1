From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sat, 08 Mar 2025 17:57:35 +0000
Message-ID: <387625.rc1986125627@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1986125627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,867 @@
> [...]
> +            ProtectKernelTunables = lib.mkDefault true;
> +            ProtectKernelModules = lib.mkDefault true;
> +            ProtectControlGroups = lib.mkDefault true;
> +            ProtectProc = lib.mkDefault "invisible";
> +            RestrictNamespaces = lib.mkDefault true;
> +            RestrictRealtime = lib.mkDefault true;
> +            RestrictSUIDSGID = lib.mkDefault true;
> +            ExecPaths = [ "/nix/store" ];

That is almost anything except the security wrappers
