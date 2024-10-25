From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Fri, 25 Oct 2024 08:58:50 +0000
Message-ID: <351056.rc1816296666@nixpkgs.nixlore.dev>
In-Reply-To: <351056.r2394605834@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.r2394605834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1816296666
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/lib-update-scripts.sh b/pkgs/applications/editors/emacs/elisp-packages/lib-update-scripts.sh

What is motivation of factoring out this `lib-update-scripts.sh`?  It has only one consumer and factoring out it adds complexity like `SOURCE` and `DIR`.
