From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: use full path for option in description
Date: Fri, 07 Feb 2025 18:36:37 +0000
Message-ID: <380127.rc1946995420@nixpkgs.nixlore.dev>
In-Reply-To: <380127.patch.a7cb5b1ba574@nixpkgs.nixlore.dev>
References: <380127@nixpkgs.nixlore.dev> <380127.patch.a7cb5b1ba574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380127#discussion_r1946995420
X-GitHub-Login: dotlambda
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

```suggestion
              install into {file}`''${services.home-assistant.configDir}/blueprints/${domain}`.
```
