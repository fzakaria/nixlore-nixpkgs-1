From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: fix availability of libexec tools
Date: Wed, 02 Apr 2025 17:31:54 +0000
Message-ID: <395155.r2737061641@nixpkgs.nixlore.dev>
In-Reply-To: <395155@nixpkgs.nixlore.dev>
References: <395155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395155#pullrequestreview-2737061641
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me.  Unfortunatelly, I can't judge on the purpose of those additional programs, but the for-loop was obviously broken and gets fixed here.  I tested only superficially: The package still builds, and `gpg -d` still decrypts files.

Note: Due to the large number of package rebuilds, this pull request should probably be targeted to the `staging` branch -- [maybe after being rebased onto a merge base of `master` and `staging`](https://github.com/NixOS/nixpkgs/blob/b19d7721ae9325afb9ba3729a09a18d203ccd6e6/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging).
