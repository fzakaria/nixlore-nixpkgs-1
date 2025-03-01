From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: update license
Date: Sat, 01 Mar 2025 09:14:42 +0000
Message-ID: <385857.rc1976371191@nixpkgs.nixlore.dev>
In-Reply-To: <385857.rc1976366946@nixpkgs.nixlore.dev>
References: <385857@nixpkgs.nixlore.dev> <385857.rc1976366946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385857#discussion_r1976371191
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

Do these binaries still say the following in about:license?

> Binaries of this product have been made available to you by the [Mozilla Project](http://www.mozilla.org/) under the Mozilla Public License 2.0 (MPL). [Know your rights](about:rights).
