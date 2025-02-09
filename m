From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Sun, 09 Feb 2025 11:43:01 +0000
Message-ID: <380265.rc1948071537@nixpkgs.nixlore.dev>
In-Reply-To: <380265.rc1948022666@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.rc1948022666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1948071537
X-GitHub-Login: gepbird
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

Pinning packages in `all-packages` is confusing, especially for `by-name` packages. +1 for dropping it from `all-packages`.
