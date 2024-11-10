From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Add nixSupport.cc-cflags-link
Date: Sun, 10 Nov 2024 17:01:33 +0000
Message-ID: <355000.c2466809637@nixpkgs.nixlore.dev>
In-Reply-To: <355000@nixpkgs.nixlore.dev>
References: <355000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355000#issuecomment-2466809637
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this as possibly bogus. The suggested use case for -fsanitize=address doesn't require this, which leads me to believe that the cc-cflags are being passed to link invocation.

There still might be a usecase for this but I don't have a good justification for it yet.
