From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: declarative blueprints
Date: Sun, 02 Feb 2025 15:38:17 +0000
Message-ID: <377688.rc1938519669@nixpkgs.nixlore.dev>
In-Reply-To: <377688.patch.da7138684bdd@nixpkgs.nixlore.dev>
References: <377688@nixpkgs.nixlore.dev> <377688.patch.da7138684bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377688#discussion_r1938519669
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -502,6 +508,49 @@ in {
> [...]
> +      map
> +        (domain: {
> +          ${domain} = mkOption {
> +            default = [ ];
> +            description = ''
> +              List of ${domain}
> +              [blueprints](https://www.home-assistant.io/docs/blueprint/) to
> +              add to {file}`$${configDir}/blueprints/${domain}`.

```suggestion
              install into {file}`$${configDir}/blueprints/${domain}`.
```
