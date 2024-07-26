From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.passlib: fix bcrypt version compatibility issue
Date: Fri, 26 Jul 2024 08:49:24 +0000
Message-ID: <330107.c2252270832@nixpkgs.nixlore.dev>
In-Reply-To: <330107@nixpkgs.nixlore.dev>
References: <330107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330107#issuecomment-2252270832
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this PR causes too many rebuilds, this should target staging branch,

beware of gotcha when changing target branch https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
