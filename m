From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzmq: fix build
Date: Sun, 15 Sep 2024 07:58:50 +0000
Message-ID: <341813.c2351445852@nixpkgs.nixlore.dev>
In-Reply-To: <341813@nixpkgs.nixlore.dev>
References: <341813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341813#issuecomment-2351445852
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does _everything_ that uses zeromq need libsodium?  If so, we might want to just link zeromq against it.  (This is nicer than propagation, because propagation is exceptionally difficult to remove down the line if it becomes unnecessary.)
