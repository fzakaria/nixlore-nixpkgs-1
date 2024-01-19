From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] live555: 2023.05.10 -> 2023.06.20
Date: Fri, 19 Jan 2024 22:49:07 +0000
Message-ID: <281240.rc1459935739@nixpkgs.nixlore.dev>
In-Reply-To: <281240.patch.4c3bb87d8cc4@nixpkgs.nixlore.dev>
References: <281240@nixpkgs.nixlore.dev> <281240.patch.4c3bb87d8cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281240#discussion_r1459935739
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/live555/default.nix b/pkgs/development/libraries/live555/default.nix
> @@ -10,17 +10,20 @@
> [...]
> +  version = "2023.06.20";
>  
>    src = fetchurl {
>      urls = [
>        "http://www.live555.com/liveMedia/public/live.${version}.tar.gz"
>        "https://download.videolan.org/contrib/live555/live.${version}.tar.gz"
>        "mirror://sourceforge/slackbuildsdirectlinks/live.${version}.tar.gz"
> +      "https://src.rrz.uni-hamburg.de/files/src/live555/live.${version}.tar.gz"

Since this mirror contains more tarballs than the others, it is better to put it as the second.

On the other hand it is just a "fixup". No need to worry.
