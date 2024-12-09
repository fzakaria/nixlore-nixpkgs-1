From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.7 -> 2.5.4
Date: Mon, 09 Dec 2024 22:08:33 +0000
Message-ID: <363684.r2490217858@nixpkgs.nixlore.dev>
In-Reply-To: <363684@nixpkgs.nixlore.dev>
References: <363684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363684#pullrequestreview-2490217858
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It seems this update will cause a lot of rebuilds, meaning it should be targeting our `staging` branch rather than `master`. Our Contributing guide describes how to rebase pull requests onto `staging` [here](https://github.com/NixOS/nixpkgs/blob/6e984ab74f3a519a4e8b88a82d30678ffdff2f8a/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging)

Let me know if you need any help, any welcome to Nixpkgs!
