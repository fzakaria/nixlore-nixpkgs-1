From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Sat, 22 Feb 2025 02:39:20 +0000
Message-ID: <369421.r2634628881@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#pullrequestreview-2634628881
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the delay. The FreeBSD stuff looks good.

I also verified that the freebsd.ports fetchgit FOD still hashed to the same value as with fetchzip.

I've been making sure to add meta.platforms to all the FreeBSD packages I've been submitting in the meantime so this should hopefully be an easy rebase on that front.

Reviewed-by: rhelmot <rhelmot@users.noreply.github.com>
