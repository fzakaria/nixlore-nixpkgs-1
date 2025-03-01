From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: update license
Date: Sat, 01 Mar 2025 08:44:29 +0000
Message-ID: <385857.rc1976366946@nixpkgs.nixlore.dev>
In-Reply-To: <385857@nixpkgs.nixlore.dev>
References: <385857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385857#discussion_r1976366946
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -545,6 +545,13 @@ lib.mapAttrs mkLicense ({
>      free = false;
>    };
>  
> +  firefox = {
> +    fullName = "Firefox Terms of Use";
> +    url = "https://www.mozilla.org/about/legal/terms/firefox/";
> +    free = false;
> +    redistributable = false;

Given that the terms don't mention redistribution, and that the free licenses still apply, I don't see why the additional terms would suddenly make it non-redistributable.
