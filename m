From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vboot_reference: 135.16209 -> 143.16463; refactor; build with flashrom; rename to vboot-utils
Date: Tue, 05 Aug 2025 11:59:39 +0000
Message-ID: <418036.rc2254131057@nixpkgs.nixlore.dev>
In-Reply-To: <418036.patch.6015511bd9d0@nixpkgs.nixlore.dev>
References: <418036@nixpkgs.nixlore.dev> <418036.patch.6015511bd9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418036#discussion_r2254131057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2106,6 +2106,7 @@ mapAliases {
>    varnish76 = throw "varnish 7.6 is EOL. Either use the LTS or upgrade."; # Added 2025-05-15
>    varnish76Packages = throw "varnish 7.6 is EOL. Either use the LTS or upgrade."; # Added 2025-05-15
>    vbetool = throw "'vbetool' has been removed as it is broken and not maintained upstream."; # Added 2025-06-11
> +  vboot_reference = throw "'vboot_reference' has been renamed to 'vboot-utils'";

This should be first only an alias and later converted to a throw.

```suggestion
  vboot_reference = vboot-utils; # Added 2025-08-05
```
