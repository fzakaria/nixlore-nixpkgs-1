From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdeltachat
Date: Wed, 17 Jan 2024 22:31:53 +0000
Message-ID: <281617.c1897172914@nixpkgs.nixlore.dev>
In-Reply-To: <281617@nixpkgs.nixlore.dev>
References: <281617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281617#issuecomment-1897172914
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Applying https://git.sr.ht/~link2xt/kdeltachat/commit/ee1bdd3d25e73b1aa1bef2d4eb09a387dbd047f1 doesn't fix it.

Are you sure it is applied? This is the only place `dc_accounts_new` is used and the patch actually fixes this problem.
