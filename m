From: "JZL" <JZL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html2text: 1.3.2a -> 2.2.3
Date: Fri, 24 May 2024 23:50:33 +0000
Message-ID: <312788.rc1614157530@nixpkgs.nixlore.dev>
In-Reply-To: <312788.rc1614139614@nixpkgs.nixlore.dev>
References: <312788@nixpkgs.nixlore.dev> <312788.rc1614139614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312788#discussion_r1614157530
X-GitHub-Login: JZL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/html2text/default.nix b/pkgs/tools/text/html2text/default.nix
> @@ -1,35 +1,24 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "http://www.mbayer.de/html2text/downloads/html2text-${version}.tar.gz";
> -    sha256 = "000b39d5d910b867ff7e087177b470a1e26e2819920dcffd5991c33f6d480392";
> +  src = fetchFromGitLab {
> +    owner = "grobian";
> +    repo = "html2text";
> +    rev = "40c175152835fc41f01d89058145c3da4f62ae3a";

Thanks, done! (I force pushed to keep the commit history neat).

Probably you already did, but I verified the tagged commit still pointed to that revision, so the hash is the same.
