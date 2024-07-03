From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice: drop 7.2.0 version
Date: Wed, 03 Jul 2024 11:18:02 +0000
Message-ID: <324301.r2156175626@nixpkgs.nixlore.dev>
In-Reply-To: <324301@nixpkgs.nixlore.dev>
References: <324301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324301#pullrequestreview-2156175626
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice to see this split finally removed. Though I'd like to have at least one other person using wlroots review this before merging, just to be safe.

You could have made this part of the update PR if you wanted to save yourself a bit of trouble.

> Btw why did the callPackage statements get removed in this PR https://github.com/NixOS/nixpkgs/pull/285888? I thought every package needs those?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md

Reviewed-by: fin444 <fin444@users.noreply.github.com>
