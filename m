From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql{,TestHook}: avoid running postgresql during builds on darwin
Date: Sun, 23 Mar 2025 17:51:41 +0000
Message-ID: <392430.c2746337874@nixpkgs.nixlore.dev>
In-Reply-To: <392430@nixpkgs.nixlore.dev>
References: <392430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392430#issuecomment-2746337874
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/MagicStack/asyncpg/issues/1236#issuecomment-2692046530, we had seen this failure already on the 24.11 branch, where the tests were still enabled.

To fix, we can apply 2b588bf4805be39c836cd56095ebd65a158e8465 on master as well. @vcunat this should also answer your question why you didn't observe that on master.
