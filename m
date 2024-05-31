From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mockoon: 6.1.0 -> 8.1.1
Date: Fri, 31 May 2024 21:55:40 +0000
Message-ID: <306091.rc1622981660@nixpkgs.nixlore.dev>
In-Reply-To: <306091.patch.eb3b9c07313c@nixpkgs.nixlore.dev>
References: <306091@nixpkgs.nixlore.dev> <306091.patch.eb3b9c07313c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306091#discussion_r1622981660
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mockoon/default.nix b/pkgs/tools/networking/mockoon/default.nix
> @@ -1,15 +1,16 @@
> [...]
>    pname = "mockoon";
> -  version = "6.1.0";
> +  version = "8.1.1";
>  
>    src = fetchurl {
> -    url = "https://github.com/mockoon/mockoon/releases/download/v${version}/mockoon-${version}.AppImage";
> -    hash = "sha256-harZU3TTIzfJoY/jAQI0dm7YSOr24Y9xk9L5ZaBLdD8=";
> +    url = "https://github.com/mockoon/mockoon/releases/download/v${version}/mockoon-${version}.x86_64.AppImage";

please update `meta.platforms` to reflect the reduced platform support
