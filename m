From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build(deps): bump actions/checkout from 4.1.4 to 4.1.5
Date: Mon, 13 May 2024 17:17:31 +0000
Message-ID: <311332.c2108303261@nixpkgs.nixlore.dev>
In-Reply-To: <311332@nixpkgs.nixlore.dev>
References: <311332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311332#issuecomment-2108303261
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that due to [`pull_request_target`](https://docs.github.com/en/actions/using-workflows/events-that-trigger-workflows#pull_request_target), the workflows in this PR aren't actually using the new `actions/checkout`, but rather the one from the base branch, so we can't rely on them being tested automatically! If you wanted to test these version updates, you'd need to create a separate PR (preferably in a fork) against this PR itself. Unlikely that `actions/checkout` would break anything, but just be aware of this.
