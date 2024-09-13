From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itstool: fix cross
Date: Fri, 13 Sep 2024 20:02:47 +0000
Message-ID: <341556.c2350067058@nixpkgs.nixlore.dev>
In-Reply-To: <341556@nixpkgs.nixlore.dev>
References: <341556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341556#issuecomment-2350067058
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the native code still works, and running aarch64 via binfmt works as well.

The program spits out a bunch of warnings - we could consider pulling in https://github.com/itstool/itstool/pull/51 to fix that.
