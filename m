From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Sun, 09 Feb 2025 23:38:42 +0000
Message-ID: <380265.rc1948269479@nixpkgs.nixlore.dev>
In-Reply-To: <380265.rc1948168496@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.rc1948168496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1948269479
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/ffigen/default.nix b/pkgs/by-name/ru/rustdesk-flutter/ffigen/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildDartApplication,
> +  fetchFromGitHub,
> +  lib,
> +  flutter,
> +}:
> +
> +buildDartApplication rec {
> +  pname = "ffigen";

https://github.com/rustdesk/rustdesk/blob/master/build.py#L173

If it is needed. It should be another PR.
