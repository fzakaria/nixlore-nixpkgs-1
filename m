From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cromite: drop
Date: Wed, 11 Jun 2025 20:59:20 +0000
Message-ID: <413020.c2964206744@nixpkgs.nixlore.dev>
In-Reply-To: <413020@nixpkgs.nixlore.dev>
References: <413020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413020#issuecomment-2964206744
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so this PR is open for 10 days and the only maintainer wants out. I do not see a way forward, at least short term and despite the discussions going on in #415695, for a proper maintenance. Given that the nixpkgs requirements for security-critical fast-moving package are currently not met, I'm going to make what will likely be an unpopular decision and merge this by the end of the week.

<hr />

Side note: I took a look at upstream repo because I was curious of the privacy related changes. Over the past 2 years it seems to have been maintained by a single maintainer. I'm also a bit surprised by some of the changes, typically this one: https://github.com/uazo/cromite/blob/v137.0.7151.72-4ea840397d139bcaf3298a54a80a93d135f7dac7/build/patches/Use-BoringSSL-for-RandBytes.patch which appears to have been to "to overcome the lack of entropy for the internal generator in some android devices" but seems to be applied for all contexts nonetheless.
