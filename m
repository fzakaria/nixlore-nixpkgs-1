From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] birdtray: fix PATH handling, move to by-name
Date: Mon, 15 Jul 2024 14:05:04 +0000
Message-ID: <327363.rc1677888966@nixpkgs.nixlore.dev>
In-Reply-To: <327363.rc1677837293@nixpkgs.nixlore.dev>
References: <327363@nixpkgs.nixlore.dev> <327363.rc1677837293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327363#discussion_r1677888966
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/birdtray/package.nix b/pkgs/by-name/bi/birdtray/package.nix
> @@ -0,0 +1,61 @@
> +{ stdenv

Same reasoning as above, people complain about reformatting.
And it makes more work as the commit has to be added to .git-blame-ignore-revs, reverting gets messier, etc.
