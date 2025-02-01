From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docling: init at 2.17.0
Date: Sat, 01 Feb 2025 13:05:08 +0000
Message-ID: <359783.c2628946279@nixpkgs.nixlore.dev>
In-Reply-To: <359783@nixpkgs.nixlore.dev>
References: <359783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359783#issuecomment-2628946279
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter thanks for the ping I noticed by coincidence that this was done this morning, great work!

@drupol I struggled in an update to one package because of a missing semchunk. Ideally I would like to leave one of the tests disabled so we can merge the PR and try to figure out how to package semchunk and re-enable the tests in a separate PR.

I've successfully built and test a --help on x86_64 darwin.
