From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-by-name.yml: Increase timeout for resolving merge commit
Date: Wed, 24 Apr 2024 18:40:51 +0000
Message-ID: <306515.r2020657148@nixpkgs.nixlore.dev>
In-Reply-To: <306515@nixpkgs.nixlore.dev>
References: <306515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306515#pullrequestreview-2020657148
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> @infinisil, do you think this is a good idea, or will we risk a bunch of by-name CI-jobs queueing up during GitHub outages?

Yeah this looks totally okay. More queued jobs doesn't sound like a problem in practice

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
