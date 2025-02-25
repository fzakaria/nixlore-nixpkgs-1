From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.helix
Date: Tue, 25 Feb 2025 23:48:39 +0000
Message-ID: <384662.c2683544248@nixpkgs.nixlore.dev>
In-Reply-To: <384662@nixpkgs.nixlore.dev>
References: <384662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384662#issuecomment-2683544248
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a bit more digging. For whatever reason, cargo is not understanding that we are trying to do a cross build, hence the non cross flags appearing.

Could be an issue with upstream package, or some issue in build environment.
