From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: use full path for option in description
Date: Thu, 13 Feb 2025 14:49:41 +0000
Message-ID: <380127.rc1954643805@nixpkgs.nixlore.dev>
In-Reply-To: <380127.rc1946995420@nixpkgs.nixlore.dev>
References: <380127@nixpkgs.nixlore.dev> <380127.rc1946995420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380127#discussion_r1954643805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -517,7 +517,7 @@ in {
>              description = ''
>                List of ${domain}
>                [blueprints](https://www.home-assistant.io/docs/blueprint/) to
> -              install into {file}`''${configDir}/blueprints/${domain}`.
> +              install into {file}`''${config.services.home-assistant.configDir}/blueprints/${domain}`.

I usually write it there, not sure if there is a consensus
