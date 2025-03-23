From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apriltag: init at v3.4.3
Date: Sun, 23 Mar 2025 15:34:44 +0000
Message-ID: <392308.c2746276603@nixpkgs.nixlore.dev>
In-Reply-To: <392308@nixpkgs.nixlore.dev>
References: <392308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392308#issuecomment-2746276603
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @infinisil Shouldn't the OWNERS bot prevent exactly this situation?

It only checks for exact commits from the [development branches](https://github.com/NixOS/nixpkgs/blob/master/ci/request-reviews/dev-branches.txt) being included in PRs, I don't think that's the case here.
