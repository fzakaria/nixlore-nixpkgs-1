From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: parmetis
Date: Wed, 07 Aug 2024 07:18:41 +0000
Message-ID: <331492.c2272790446@nixpkgs.nixlore.dev>
In-Reply-To: <331492@nixpkgs.nixlore.dev>
References: <331492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331492#issuecomment-2272790446
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick fix / workaround, you can use `nix-prefetch-url https://web.archive.org/http://glaros.dtc.umn.edu/gkhome/fetch/sw/parmetis/parmetis-4.0.3.tar.gz` and then build again.
