From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: update license
Date: Mon, 03 Mar 2025 08:41:59 +0000
Message-ID: <385857.rc1977087943@nixpkgs.nixlore.dev>
In-Reply-To: <385857.rc1976577151@nixpkgs.nixlore.dev>
References: <385857@nixpkgs.nixlore.dev> <385857.rc1976577151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385857#discussion_r1977087943
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -119,7 +119,13 @@ stdenv.mkDerivation {
> [...]
>      description = "Mozilla Firefox, free web browser (binary package)";
>      homepage = "https://www.mozilla.org/firefox/";
> -    license = licenses.mpl20;
> +    license = {
> +      shortName = "firefox";
> +      fullName = "Firefox Terms of Use";
> +      url = "https://www.mozilla.org/about/legal/terms/firefox/";
> +      free = false;

```
# "You Are Responsible for the Consequences of Your Use of Firefox"
# (despite the heading, not an indemnity clause) states the following:
#
# > You agree that you will not use Firefox to infringe anyone’s rights
# > or violate any applicable laws or regulations.
# >
# > You will not do anything that interferes with or disrupts Mozilla’s
# > services or products (or the servers and networks which are connected
# > to Mozilla’s services).
#
# This conflicts with FSF freedom 0: "The freedom to run the program as
# you wish, for any purpose". (Why should Mozilla be involved in
# instances where you break your local laws just because you happen to
# use Firefox whilst doing it?)
```

Better?
