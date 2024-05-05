From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> feature_11
Date: Sun, 05 May 2024 12:00:37 +0000
Message-ID: <304476.rc1590292676@nixpkgs.nixlore.dev>
In-Reply-To: <304476@nixpkgs.nixlore.dev>
References: <304476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304476#discussion_r1590292676
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/0005-drop-scintilla-ime.patch b/pkgs/by-name/ae/aegisub/0005-drop-scintilla-ime.patch
> @@ -0,0 +1,327 @@
> +diff --git a/src/meson.build b/src/meson.build
> +index 1c97c0c85..b01ad5e90 100644
> +--- a/src/meson.build

Could you try sending this patch upstream? We don't usually keep large patches in the tree.
