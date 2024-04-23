From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: add concurrency group to check-by-name workflow
Date: Tue, 23 Apr 2024 23:59:19 +0000
Message-ID: <306072.r2018522156@nixpkgs.nixlore.dev>
In-Reply-To: <306072@nixpkgs.nixlore.dev>
References: <306072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306072#pullrequestreview-2018522156
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Briefly tested it in https://github.com/tweag/nixpkgs/pull/92, seems to work!

(this is necessary because this PR itself uses the workflow file from the base branch, so this file itself is not even evaluated)

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
