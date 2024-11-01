From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pythonPackages.pyscard
Date: Fri, 01 Nov 2024 08:39:25 +0000
Message-ID: <352598.c2451518073@nixpkgs.nixlore.dev>
In-Reply-To: <352598@nixpkgs.nixlore.dev>
References: <352598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352598#issuecomment-2451518073
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it became a problem when 2bdb00de8d93cd17e13096b39fd3fff1807375ed dropped, because at that moment https://github.com/LudovicRousseau/pyscard/commit/84235c99657994a4bea774340a91704a92c13411 got into the package and I presume that's where it goes wrong.

I don't get why it's a problem for the build though
