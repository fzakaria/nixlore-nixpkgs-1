From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limesurvey: switch to nginx
Date: Tue, 09 Jul 2024 08:26:09 +0000
Message-ID: <325665.rc1669989403@nixpkgs.nixlore.dev>
In-Reply-To: <325665.rc1669423388@nixpkgs.nixlore.dev>
References: <325665@nixpkgs.nixlore.dev> <325665.rc1669423388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325665#discussion_r1669989403
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -27,6 +27,7 @@ let
>            ]
>          ]
>        );
> +      return json_decode('${builtins.toJSON cfg.config}', true);

Yeah the diff was messed up, thanks for catching it
