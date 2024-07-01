From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Mon, 01 Jul 2024 21:39:09 +0000
Message-ID: <307459.rc1661567223@nixpkgs.nixlore.dev>
In-Reply-To: <307459.rc1661537308@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.rc1661537308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1661567223
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/freshrss/extensions/default.nix b/pkgs/servers/web-apps/freshrss/extensions/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +          homepage = "https://github.com/FreshRSS/Extensions/tree/master/xExtension-TitleWrap";
> +          license = lib.licenses.agpl3Only;
> +          maintainers = [ lib.maintainers.stunkymonkey ];
> +        };
> +      };
> +
> +      youtube = buildFreshRssExtension {
> +        FreshRssExtUniqueId = "YoutTube";

nice catch. should be resolved.
