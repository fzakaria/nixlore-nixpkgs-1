From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Wed, 21 May 2025 01:08:50 +0000
Message-ID: <409110.rc2099109875@nixpkgs.nixlore.dev>
In-Reply-To: <409110.rc2098466993@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev> <409110.rc2098466993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#discussion_r2099109875
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -193,129 +123,53 @@
> [...]
> -    "ftp://mirror.netcologne.de/savannah/"
> -    "ftp://nongnu.uib.no/pub/nongnu/"
> -    "ftp://mirrors.fe.up.pt/pub/nongnu/"
> -    "ftp://ftp.twaren.net/Unix/NonGNU/"
> -    "ftp://savannah-nongnu-org.ip-connect.vn.ua/mirror/savannah.nongnu.org/"
> -    "ftp://ftp.mirrorservice.org/sites/download.savannah.gnu.org/releases/"
> +    # Canonical upstream mirror without redirects
> +    "https://download-mirror.savannah.gnu.org/releases/freetype/"

Whoops, thanks, fixed. (That was the URL I was testing with…)

(wrote this comment earlier but it didn’t post)
