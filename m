From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `recutils`: Encryption support, UUID support, Bash builtins
Date: Mon, 28 Oct 2024 21:59:09 +0000
Message-ID: <351773.rc1819826061@nixpkgs.nixlore.dev>
In-Reply-To: <351773.rc1819759169@nixpkgs.nixlore.dev>
References: <351773@nixpkgs.nixlore.dev> <351773.rc1819759169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351773#discussion_r1819826061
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

To group by dependency reason. `curl` is always required, `bc` and `check` for the check phase. I changed it to match the feature flags.
