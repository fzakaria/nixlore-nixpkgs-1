From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: update darwin support patch to 11.5.0
Date: Thu, 26 Sep 2024 21:20:52 +0000
Message-ID: <335554.c2377959976@nixpkgs.nixlore.dev>
In-Reply-To: <335554@nixpkgs.nixlore.dev>
References: <335554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335554#issuecomment-2377959976
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the patch is still needed. The conflict was caused by e0464e47880a69896f0fb1810f00e0de469f770a "treewide: replace `stdenv.is` with `stdenv.hostPlatform.is`". Rebased past it.
