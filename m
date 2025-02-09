From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Sun, 09 Feb 2025 13:24:21 +0000
Message-ID: <380265.rc1948105457@nixpkgs.nixlore.dev>
In-Reply-To: <380265.rc1948022666@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.rc1948022666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1948105457
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -4,7 +4,7 @@
>    cargo,
>    copyDesktopItems,
>    fetchFromGitHub,
> -  flutter319,
> +  flutter,

Anyway. It is discussed in https://github.com/NixOS/nixpkgs/issues/273534. No absolute way is provied. I just want to keep it like this.
