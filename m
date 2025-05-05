From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: init at 0.5.0-rc.5; nixos/matrix-continuwuity: init
Date: Mon, 05 May 2025 14:27:02 +0000
Message-ID: <400637.rc2073561419@nixpkgs.nixlore.dev>
In-Reply-To: <400637.rc2072947809@nixpkgs.nixlore.dev>
References: <400637@nixpkgs.nixlore.dev> <400637.rc2072947809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400637#discussion_r2073561419
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/continuwuity.nix b/nixos/modules/services/matrix/continuwuity.nix
> @@ -0,0 +1,265 @@
> [...]
> +        NoNewPrivileges = true;
> +        ProtectClock = true;
> +        ProtectControlGroups = true;
> +        ProtectHome = true;
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;

Done
