From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: improve local build
Date: Wed, 26 Mar 2025 09:46:21 +0000
Message-ID: <393125.c2753785105@nixpkgs.nixlore.dev>
In-Reply-To: <393125@nixpkgs.nixlore.dev>
References: <393125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393125#issuecomment-2753785105
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this!

I think we could get away with disabling tests for `anytype-heart`, it's mostly a self-contained go package. The time savings for consumers are pretty significant. I'd enable the test suite when making updates. Can you please add that to the PR?
