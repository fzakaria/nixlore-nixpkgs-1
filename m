From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move packages maintained by lucperkins to pkgs/by-name
Date: Fri, 03 May 2024 19:43:04 +0000
Message-ID: <308863.r2038896038@nixpkgs.nixlore.dev>
In-Reply-To: <308863@nixpkgs.nixlore.dev>
References: <308863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308863#pullrequestreview-2038896038
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good! (got pinged as I co-maintain wizer)

However, this shouldn't actually be necessary:

> There’s no need to migrate existing packages to pkgs/by-name. That will be [done automatically](https://github.com/NixOS/nixpkgs/pull/211832) as the next and final step of RFC 140. See also the [guide on manual pkgs/by-name migration](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#manual-migration-guidelines).

https://discourse.nixos.org/t/ci-will-soon-enforce-pkgs-by-name-for-new-packages/38098

Reviewed-by: amesgen <amesgen@users.noreply.github.com>
