From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.sphinxcontrib_newsfeed
Date: Fri, 27 Oct 2023 01:24:19 +0000
Message-ID: <263504.c1782148281@nixpkgs.nixlore.dev>
In-Reply-To: <263504@nixpkgs.nixlore.dev>
References: <263504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263504#issuecomment-1782148281
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR will not fix this problem.
We need to relax the constraint of docutils version for checking.
