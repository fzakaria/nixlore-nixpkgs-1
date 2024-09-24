From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: skip some TLS tests on 20.x and 18.x
Date: Tue, 24 Sep 2024 00:48:02 +0000
Message-ID: <344086.c2369876657@nixpkgs.nixlore.dev>
In-Reply-To: <344086@nixpkgs.nixlore.dev>
References: <344086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344086#issuecomment-2369876657
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> once the caches have been populated I'll try to see if the tests pass with that commit applied

~afaik that change will make every dependent rebuild anyways. If these tests are disabled I would push for them to only be re-enabled until the next staging-next cycle to avoid wasting resources/compute doing 5k rebuilds per platform. (Including big packages like web engines)~

Edit: Misunderstood the cache the other way around, leaving as draft while the dependencies of nodejs are built to avoid this being merged before you have a chance to test the potential patch.
