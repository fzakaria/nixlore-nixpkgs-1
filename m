From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: fix binaries not being able to find libstdc++
Date: Wed, 24 Jul 2024 14:19:29 +0000
Message-ID: <329033.r2196885328@nixpkgs.nixlore.dev>
In-Reply-To: <329033@nixpkgs.nixlore.dev>
References: <329033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329033#pullrequestreview-2196885328
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~~I don't have a strong opinion about that, but I would prefer if we stay explicit about which triplet we patch, and list them one by one. What do you think @h7x4 ?~~

Since there's a lot of triplets, lets keep the find command for matching all linux triplets automatically.
