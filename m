From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: update license
Date: Sat, 01 Mar 2025 13:33:47 +0000
Message-ID: <385857.rc1976408554@nixpkgs.nixlore.dev>
In-Reply-To: <385857.rc1976366946@nixpkgs.nixlore.dev>
References: <385857@nixpkgs.nixlore.dev> <385857.rc1976366946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385857#discussion_r1976408554
X-GitHub-Login: keysmashes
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

Good point! [The file containing that text](https://github.com/mozilla/gecko-dev/blob/63ee2f21e89042133837bff57786a768462d696a/browser/base/content/overrides/app-license.html) has not been touched in nearly 2 years, so I would _presume_ so, but I haven't downloaded a recent binary to check.

The binaries definitely at least used to be MPL-2.0: https://bugzilla.mozilla.org/show_bug.cgi?id=464994#c15
