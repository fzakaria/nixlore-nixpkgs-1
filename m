From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: 26.1.3 -> 26.1.9
Date: Thu, 20 Jun 2024 20:21:19 +0000
Message-ID: <320861.rc1648085581@nixpkgs.nixlore.dev>
In-Reply-To: <320861.rc1645252003@nixpkgs.nixlore.dev>
References: <320861@nixpkgs.nixlore.dev> <320861.rc1645252003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320861#discussion_r1648085581
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix

It's still a package that is unmaintained upstream and will likely break again, and that I don't use outside of Itch itself (and thus I wasn't really maintaining it).

I only made a package in the first place because why not. But now that there are answers to that question...

(And I didn't package `itch-setup` because it didn't build)

So, unless someone else wants to maintain this, I'd say it's better to remove it.
