From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Fri, 01 Dec 2023 00:53:14 +0000
Message-ID: <269356.c1835206550@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1835206550
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I see yeah. Then how about using GitHub Actions to test this instead for now? This is one way to not be reliant on ofborg. This only works in this case because it doesn't need a huge amount of resources.
