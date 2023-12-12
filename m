From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbig2dec: Fix cross-compilation
Date: Tue, 12 Dec 2023 07:23:50 +0000
Message-ID: <273610.c1851433149@nixpkgs.nixlore.dev>
In-Reply-To: <273610@nixpkgs.nixlore.dev>
References: <273610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273610#issuecomment-1851433149
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what you mean, the libtool fixup seems unrelated? And the ./autogen.sh script passes all its arguments to ./configure, as far as I read. Ultimately both solutions are valid, but setting autogen as configure script seems to be done more often in the tree and is more easily discoverable.
