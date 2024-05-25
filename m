From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Sat, 25 May 2024 17:52:13 +0000
Message-ID: <309156.rc1614790959@nixpkgs.nixlore.dev>
In-Reply-To: <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1614790959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,307 @@
> [...]
> +                  The https port to listen on, default `-1`, if you want to enable https, set it to non `-1`
> +                '';
> +              };
> +              force_https = lib.mkOption {
> +                type = lib.types.bool;
> +                default = false;
> +                description = ''
> +                  Whether the HTTPS protocol is forcibly, if it is set to True, the user can only access the website through HTTPS

```suggestion
                  Whether HTTPS protocol is forced, if true the user can only access the website through HTTPS.
```
