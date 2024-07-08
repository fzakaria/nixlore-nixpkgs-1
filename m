From: "michaelglass" <michaelglass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mydumper: 0.14.1-1 -> 0.16.9-1
Date: Mon, 08 Jul 2024 16:22:06 +0000
Message-ID: <325566.rc1668937461@nixpkgs.nixlore.dev>
In-Reply-To: <325566@nixpkgs.nixlore.dev>
References: <325566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325566#discussion_r1668937461
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/mydumper/default.nix b/pkgs/tools/backup/mydumper/default.nix
> @@ -1,29 +1,39 @@
> [...]
>  
>    buildInputs = [
> -    glib pcre
> -    libmysqlclient libressl
> -    zlib zstd
> +    glib
> +    pcre
> +    libmysqlclient

💭 this could be configurable so you can swap out mysql instead
