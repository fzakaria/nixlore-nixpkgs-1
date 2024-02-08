From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tor: disabled tests on aarch32
Date: Thu, 08 Feb 2024 17:21:52 +0000
Message-ID: <286792.c1934600453@nixpkgs.nixlore.dev>
In-Reply-To: <286792@nixpkgs.nixlore.dev>
References: <286792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286792#issuecomment-1934600453
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted upstream that the tests are failing on linux/aarch32 https://gitlab.torproject.org/tpo/core/tor/-/issues/40912
@prusnak Can you recheck the darwin/aarch64 build without `doCheck` disabled? I want to make sure those tests are still failing. And If they still do I can submit upstream a bug for them. Thanks.
