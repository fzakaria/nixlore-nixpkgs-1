From: "supinie" <supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Thu, 12 Sep 2024 13:46:59 +0000
Message-ID: <337781.rc1756910106@nixpkgs.nixlore.dev>
In-Reply-To: <337781.rc1756574819@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev> <337781.rc1756574819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#discussion_r1756910106
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +          vulkan-loader
> +          wayland
> +          libGL
> +        ]
> +      }
> +  '';
> +
> +  # these need to be linked twice otherwise nothing will render(?!)

You are right, before I had troubles with a white screen on servo.org but it is working now
