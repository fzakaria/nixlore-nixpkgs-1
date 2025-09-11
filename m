From: "Moon-Clip" <Moon-Clip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.jemalloc
Date: Thu, 11 Sep 2025 09:31:41 +0000
Message-ID: <348660.c3279503031@nixpkgs.nixlore.dev>
In-Reply-To: <348660@nixpkgs.nixlore.dev>
References: <348660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348660#issuecomment-3279503031
X-GitHub-Login: Moon-Clip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this was resolved by facebook/jemalloc#8, but currently the jemalloc package still uses the archived, pre-facebook fork version of the repo, so that would need to be updated to resolve this.
