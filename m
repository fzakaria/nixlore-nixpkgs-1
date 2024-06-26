From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Wed, 26 Jun 2024 10:55:49 +0000
Message-ID: <321601.c2191407471@nixpkgs.nixlore.dev>
In-Reply-To: <321601@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#issuecomment-2191407471
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pastly so currently this PR causes a lot of rebuilds, which means it should target staging branch.

staging already has tornado 6.4.1, so you can drop this patch

to read more about branches workflow https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging

please note a gotcha when changing target branch for a PR https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
