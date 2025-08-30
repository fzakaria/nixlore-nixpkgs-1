From: "mlaradji" <mlaradji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tribler: 7.14.0 -> 8.2.3
Date: Sat, 30 Aug 2025 16:24:59 +0000
Message-ID: <388333.c3239381856@nixpkgs.nixlore.dev>
In-Reply-To: <388333@nixpkgs.nixlore.dev>
References: <388333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388333#issuecomment-3239381856
X-GitHub-Login: mlaradji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[mkg20001](https://github.com/mkg20001) Thanks for the `webargs` fix! Yeah, I faced that issue locally, but for some reason the CI would pass regardless, and I thought that perhaps it is a local issue on my end.

I am wondering if I should add a release notes for this PR, because while version 8 Tribler can export version 7 configs without issue, it has a major difference: Tribler 8 is a webapp, while Tribler 7 is a gui app.
