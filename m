From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Thu, 27 Mar 2025 16:30:29 +0000
Message-ID: <388953.c2758665679@nixpkgs.nixlore.dev>
In-Reply-To: <388953@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#issuecomment-2758665679
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increased the connect timeout of `curl` so the tests are more likely to pass (finicky tests failing in 40ms of no connection). 🤞 this will help. #393760 can reduce the useless OCSP noise in tests.
