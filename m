From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_thunderbird-bin-unwrapped:_115.13.0_=E2=86=92_1?= =?utf-8?q?28.1.0esr?=
Date: Sat, 24 Aug 2024 07:23:11 +0000
Message-ID: <336105.rc1729788734@nixpkgs.nixlore.dev>
In-Reply-To: <336105.patch.76c3e5c1abf3@nixpkgs.nixlore.dev>
References: <336105@nixpkgs.nixlore.dev> <336105.patch.76c3e5c1abf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336105#discussion_r1729788734
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
> @@ -12,6 +12,7 @@
>  , baseName ? "firefox"
>  , basePath ? "pkgs/applications/networking/browsers/firefox-bin"
>  , baseUrl
> +, versionPrefix ? ""

This should be postfix or suffix.
