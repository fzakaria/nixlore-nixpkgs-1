From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python312Packages.pymilter: fix test failure deprecation for pytest assertEqual(s) function
Date: Mon, 13 May 2024 00:19:30 +0000
Message-ID: <311086.c2106428065@nixpkgs.nixlore.dev>
In-Reply-To: <311086@nixpkgs.nixlore.dev>
References: <311086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311086#issuecomment-2106428065
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have submitted an issue to replace the bsddb3 dependency for pymilter : https://github.com/sdgathman/pymilter/issues/61 

I plan to replace `bsddb3` by `berkeleydb` in the following PR : https://github.com/NixOS/nixpkgs/pull/311198
