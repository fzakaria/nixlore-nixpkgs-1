From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: build with correct passwd path
Date: Wed, 01 May 2024 18:39:46 +0000
Message-ID: <308325.c2088903021@nixpkgs.nixlore.dev>
In-Reply-To: <308325@nixpkgs.nixlore.dev>
References: <308325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308325#issuecomment-2088903021
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is a change to openssh which requires massive rebuilds, the PR should go to staging.
Please ensure to _rebase_ (do not simply change the branch target!) as per the contribution guidelines here: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging

Marking as draft in the meantime.
