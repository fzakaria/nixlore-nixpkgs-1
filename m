From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] follow: init at 0.0.1-alpha.17
Date: Thu, 19 Sep 2024 20:12:18 +0000
Message-ID: <341356.rc1767537571@nixpkgs.nixlore.dev>
In-Reply-To: <341356.patch.46acebfcb715@nixpkgs.nixlore.dev>
References: <341356@nixpkgs.nixlore.dev> <341356.patch.46acebfcb715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341356#discussion_r1767537571
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/follow/package.nix b/pkgs/by-name/fo/follow/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  env = {
> +    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +    VITE_WEB_URL = "https://app.follow.is";
> +    VITE_API_URL = "https://api.follow.is";
> +    VITE_IMGPROXY_URL = "https://thumbor.follow.is";
> +    VITE_SENTRY_DSN = "https://e5bccf7428aa4e881ed5cb713fdff181@o4507542488023040.ingest.us.sentry.io/4507570439979008";
> +    VITE_BUILD_TYPE = "production";
> +    VITE_POSTHOG_KEY = "phc_EZGEvBt830JgBHTiwpHqJAEbWnbv63m5UpreojwEWNL";

Please add a link pointing to where these *magic* variables are from.
