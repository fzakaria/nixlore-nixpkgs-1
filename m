From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc 1.73.0 (cross-compilation)
Date: Mon, 04 Dec 2023 22:14:56 +0000
Message-ID: <271736.c1839576136@nixpkgs.nixlore.dev>
In-Reply-To: <271736@nixpkgs.nixlore.dev>
References: <271736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271736#issuecomment-1839576136
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is important actually, I reported this because a cross build of one of my configurations was failing, but it works now (and I just noticed that it would have been failing to build buildPackages.rustc instead of pkgs.rustc which this is about). From my side, feel free to close this.
