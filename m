From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deliantra-server: use perl536; fix build
Date: Wed, 15 Nov 2023 13:58:31 +0000
Message-ID: <267659.c1812584334@nixpkgs.nixlore.dev>
In-Reply-To: <267659@nixpkgs.nixlore.dev>
References: <267659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267659#issuecomment-1812584334
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did the build first with nix-shell using g++12 and 13. did not realize that gcc was pinned to g++-10 so do have fixes so modern g++ works but reverted them to make the diff smaller, as with g++-10, only using the older perl is needed to build.
