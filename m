From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Fri, 25 Oct 2024 13:44:48 +0000
Message-ID: <351056.rc1816717321@nixpkgs.nixlore.dev>
In-Reply-To: <351056.rc1816296666@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.rc1816296666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1816717321
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/lib-update-scripts.sh b/pkgs/applications/editors/emacs/elisp-packages/lib-update-scripts.sh

I am cogitating to split the functions here so that they could be loaded via `source lib-update-scripts.sh` and so be executed interactively.

E.g. the function that tests the package set can be run whether the set was generated locally or downloaded from the overlay.
