From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: remove stdenv fully
Date: Wed, 19 Mar 2025 05:05:31 +0000
Message-ID: <391178.c2735346392@nixpkgs.nixlore.dev>
In-Reply-To: <391178@nixpkgs.nixlore.dev>
References: <391178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391178#issuecomment-2735346392
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the thing I was seeing earlier was that the warnings were being triggered in-tree simply by accessing pkgsCross.x86_64-freebsd.qt6Packages.accounts-qt, so a throw would probably trip there too.
