From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Mon, 13 May 2024 13:48:15 +0000
Message-ID: <309573.rc1598510955@nixpkgs.nixlore.dev>
In-Reply-To: <309573.rc1597792283@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.rc1597792283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1598510955
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/wazuh/generate-agent-config.nix b/nixos/modules/services/security/wazuh/generate-agent-config.nix
> @@ -0,0 +1,169 @@
> +{ cfg, pkgs }:
> +pkgs.writeText "ossec.conf" ''

Agreed, we could simplify this. I'll explore just using substitution.
