From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: remove `withoutJit` passthru
Date: Thu, 31 Oct 2024 18:37:53 +0000
Message-ID: <352679.c2450579125@nixpkgs.nixlore.dev>
In-Reply-To: <352679@nixpkgs.nixlore.dev>
References: <352679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352679#issuecomment-2450579125
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I see. Would it make sense to remove the `enableJIT` option from the module then as the jitiness can already be set via the package?
