From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "top-level: use callPackages where inheriting packages"
Date: Fri, 19 Jan 2024 02:24:15 +0000
Message-ID: <281932.c1899539342@nixpkgs.nixlore.dev>
In-Reply-To: <281932@nixpkgs.nixlore.dev>
References: <281932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281932#issuecomment-1899539342
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These 3 use callPackage within the file, so those derivations were already overridable, and using callPackages to pull them in means that override gets replaced with the wrong one that doesn't include all the arguments they use.

I think we should instead formalize how to construct these package sets.
