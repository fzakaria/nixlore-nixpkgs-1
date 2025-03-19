From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rp: init at 2.1.4
Date: Wed, 19 Mar 2025 19:00:46 +0000
Message-ID: <390159.r2699750652@nixpkgs.nixlore.dev>
In-Reply-To: <390159@nixpkgs.nixlore.dev>
References: <390159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390159#pullrequestreview-2699750652
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It is somehow a convention to order the attributes as follows:

* pname
* version
* src
* sourceRoot
* *inputs
* *Phase
* meta

But it doesn't really matter. I also annotated some stuff that I would have done differently, but doesn't really matter either.

As you already waited 4 days for your first-time-contribution, I wouldn't wait for another iteration here and go ahead and merge this.

Welcome to the community! :tada:

Reviewed-by: matthiasbeyer <matthiasbeyer@users.noreply.github.com>
