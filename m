From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bootstrap tools cross add s390x
Date: Tue, 13 Aug 2024 16:00:49 +0000
Message-ID: <332462.c2286602944@nixpkgs.nixlore.dev>
In-Reply-To: <332462@nixpkgs.nixlore.dev>
References: <332462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332462#issuecomment-2286602944
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Note that in order for fetch to work reliably the tarballs need to be manually uploaded to `tarballs.nixos.org`: https://github.com/NixOS/nixpkgs/tree/master/maintainers/scripts/bootstrap-files#how-to-request-the-bootstrap-seed-update
> > Can you re-generate the commit again? It should place the exact commands uploader needs to run to get the files to `tarballs.nixos.org`. A separate PR should be fine.
> 
> please check #334334

Thank you!

> though it may take 1-2 days until hydra builds this.

Can you clarify that a bit? The script generates references to binaries that hydra already built. There should be nothing extra to do (apart from uploading) to use them.
