From: "Hobr" <Hobr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> feature_11
Date: Thu, 30 May 2024 14:00:42 +0000
Message-ID: <304476.rc1620784399@nixpkgs.nixlore.dev>
In-Reply-To: <304476.rc1620708042@nixpkgs.nixlore.dev>
References: <304476@nixpkgs.nixlore.dev> <304476.rc1620708042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304476#discussion_r1620784399
X-GitHub-Login: Hobr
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

> ??

Because the software's MacOS IME input function depends on wxWidgets's private objects, so need to build wxWidgets for linking the obj in Darwin.
