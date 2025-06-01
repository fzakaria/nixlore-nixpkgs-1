From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Sun, 01 Jun 2025 20:21:38 +0000
Message-ID: <411771.rc2119558116@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2119558116
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,122 @@
> [...]
> +        ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
> +        ProtectSystem = "full";
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +          "AF_UNIX"

What does it need the last one for?
