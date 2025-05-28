From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pretalx: 2024.3.1 -> 2025.1.0
Date: Wed, 28 May 2025 21:00:05 +0000
Message-ID: <411784.rc2112744132@nixpkgs.nixlore.dev>
In-Reply-To: <411784.rc2112728991@nixpkgs.nixlore.dev>
References: <411784@nixpkgs.nixlore.dev> <411784.rc2112728991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411784#discussion_r2112744132
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretalx/plugins/pages.nix b/pkgs/by-name/pr/pretalx/plugins/pages.nix
> @@ -7,14 +7,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pretalx-pages";
> -  version = "1.6.0";
> +  version = ".1.6.1";

Upgraded to 1.7.0 instead.
