From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.19.2 -> 4.22.2
Date: Wed, 19 Feb 2025 16:39:18 +0000
Message-ID: <382863.r2627391578@nixpkgs.nixlore.dev>
In-Reply-To: <382863@nixpkgs.nixlore.dev>
References: <382863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382863#pullrequestreview-2627391578
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We don't need multiple commits bumping partial versions, when we're not in fact going to test and ship the intermediate versions. 

Additionally, the commit messages lack motivation/changelog references. Only the git repository is persistent, GitHub's history might very well not be. 

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages
