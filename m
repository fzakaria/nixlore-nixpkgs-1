From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sat, 24 May 2025 21:23:23 +0000
Message-ID: <385143.rc2105941502@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2027496817@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2027496817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2105941502
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +253,251 @@ in
> [...]
> +              config = {
> +                services.matrix-synapse = {
> +                  # ...
> +                };
> +              };
> +            };
> +          }
> +          ```

Unfortunately, it looks like this leads to CI failure: this requires an "example title", and when I try to add one like the ones already there in the rest of the codebase I fall upon https://github.com/NixOS/nixpkgs/issues/214209 :smiling_face_with_tear:
