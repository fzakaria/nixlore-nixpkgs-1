From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: 0.12.3 -> 0.13.1
Date: Sat, 23 Mar 2024 13:59:19 +0000
Message-ID: <298364.rc1536637846@nixpkgs.nixlore.dev>
In-Reply-To: <298364.patch.8458fcf73afb@nixpkgs.nixlore.dev>
References: <298364@nixpkgs.nixlore.dev> <298364.patch.8458fcf73afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298364#discussion_r1536637846
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23078,8 +23078,6 @@ with pkgs;
>  
>    libstroke = callPackage ../development/libraries/libstroke { };
>  
> -  libstrophe = callPackage ../development/libraries/libstrophe { };

Feel free to not follow my suggestion here, but

Split it in two PRs: 
- the first moving to by-name;
- the second doing the version bump.

Sometimes the Git algorithms do not recognize the file being moved, treating it as a "remove plus creation".

I believe it is something more common when the file being moved becomes heavily modified.
Also in the case of reviewing a large PR, the GitHub viewer treats it as a huge commit, and such "remove plus creation" phenomenon appears.
But at least the GitHub interface allows viewing each commit in isolation.
Then, the splitting it is a good counter-measure.
