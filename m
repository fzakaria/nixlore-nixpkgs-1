From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "top-level: use callPackages where inheriting packages"
Date: Fri, 19 Jan 2024 02:22:43 +0000
Message-ID: <281932.c1899538253@nixpkgs.nixlore.dev>
In-Reply-To: <281932@nixpkgs.nixlore.dev>
References: <281932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281932#issuecomment-1899538253
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this has something to do with how the package set is actually called, so we have to evaluate the use of `callPackages` case by case. Let's revert it as a whole for now.
