From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Tue, 23 Jan 2024 20:32:51 +0000
Message-ID: <282184.c1906872427@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1906872427
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And for end users of jaxlib, they should behave pretty much the same. Is my understanding correct? Thanks!

Yes, that's exactly right!

> This seems to suggest that the jaxlib we have in this case is not enabled for cuda support.

Nice find! Huh, very weird. We're building with all the GPU/CUDA flags turned on AFAIK. Also, it's surprising to me that jaxlib-bin isn't working on your system since upstream builds that and we make only minor modifications
