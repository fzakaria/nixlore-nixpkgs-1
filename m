From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `recutils`: Encryption support, UUID support, Bash builtins
Date: Mon, 28 Oct 2024 22:00:10 +0000
Message-ID: <351773.rc1819827416@nixpkgs.nixlore.dev>
In-Reply-To: <351773.rc1819759169@nixpkgs.nixlore.dev>
References: <351773@nixpkgs.nixlore.dev> <351773.rc1819759169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351773#discussion_r1819827416
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recutils/package.nix b/pkgs/by-name/re/recutils/package.nix
> @@ -1,9 +1,19 @@
>  { lib
>  , stdenv
>  , fetchurl
> +, curl

I realize as I wrote this that the `bash` dependency doesn't follow this pattern. I can change it back if this isn't a common style.
