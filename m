From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: update license
Date: Sat, 01 Mar 2025 09:01:08 +0000
Message-ID: <385857.rc1976369339@nixpkgs.nixlore.dev>
In-Reply-To: <385857.rc1976366946@nixpkgs.nixlore.dev>
References: <385857@nixpkgs.nixlore.dev> <385857.rc1976366946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385857#discussion_r1976369339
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

I'm not entirely sure that MPL-2.0 _does_ still apply. §3.2b:

> You may distribute such Executable Form under the terms of this License, or sublicense it under different terms, provided that the license for the Executable Form does not attempt to limit or alter the recipients’ rights in the Source Code Form under this License.

so, by my interpretation, Mozilla are exercising the "sublicense it [the binary] under different terms" clause, and it's at best unclear whether they still intend MPL-2.0 to apply to the binaries they distribute.
