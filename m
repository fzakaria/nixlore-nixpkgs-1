From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 14 Mar 2025 10:50:06 +0000
Message-ID: <380731.rc1995331294@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc1994375509@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc1994375509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1995331294
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,89 @@
> [...]
> +        '';
> +
> +        EnvironmentFile = cfg.environmentFile;
> +
> +        DynamicUser = true;
> +        LockPersonality = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;

I think it would make sense to turn PrivateDevices off, as it clearly seems to breaks a feature
