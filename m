From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> feature_11
Date: Sat, 22 Jun 2024 00:02:20 +0000
Message-ID: <304476.rc1649504545@nixpkgs.nixlore.dev>
In-Reply-To: <304476.rc1620708042@nixpkgs.nixlore.dev>
References: <304476@nixpkgs.nixlore.dev> <304476.rc1620708042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304476#discussion_r1649504545
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -63,11 +60,23 @@ let
>      CoreText
>      IOKit
>      OpenAL
> -    QuartzCore;
> +    QuartzCore
> +    # wxWidgets

Then this line is just a malformed comment?
