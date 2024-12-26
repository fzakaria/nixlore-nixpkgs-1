From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 05.01.01 -> 05.02.01
Date: Thu, 26 Dec 2024 20:09:12 +0000
Message-ID: <368389.c2563069821@nixpkgs.nixlore.dev>
In-Reply-To: <368389@nixpkgs.nixlore.dev>
References: <368389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368389#issuecomment-2563069821
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the upstream fix should have worked -- can you give more details on how you tried to apply it/log output? Because AFAIK (but not an autoconf expert), it should have changed the test of `-ffat-lto-objects` to fail on error during the `./configure` phase. If you build with `--keep-failed`, does the `env-vars` contain `-ffat-lto-objects`? I suspect not, if your substituteInPlace works
