From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: expose package
Date: Sun, 27 Oct 2024 18:10:00 +0000
Message-ID: <347748.rc1818152892@nixpkgs.nixlore.dev>
In-Reply-To: <347748.patch.3e1702616341@nixpkgs.nixlore.dev>
References: <347748@nixpkgs.nixlore.dev> <347748.patch.3e1702616341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347748#discussion_r1818152892
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -307,44 +331,34 @@ in
> [...]
> +                  installation_mode = "normal_installed";
> +                  install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
> +                }
> +              ) cfg.languagePacks
> +            );
> +          };
> +
> +        };

I am not sure this (and the other) reformatting should be in the same PR (and commit!) as the added feature.

That said, the changes look fine to me.
