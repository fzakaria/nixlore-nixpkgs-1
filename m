From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_upbound:_0.36.1_->_0.36.2,_upbound-main:_0.37.0?= =?utf-8?q?-0.rc.0.38.g797e121_->=E2=80=A6?=
Date: Tue, 24 Dec 2024 20:32:58 +0000
Message-ID: <366766.rc1896953390@nixpkgs.nixlore.dev>
In-Reply-To: <366766.patch.95a6a51e116a@nixpkgs.nixlore.dev>
References: <366766@nixpkgs.nixlore.dev> <366766.patch.95a6a51e116a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366766#discussion_r1896953390
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbound/update.sh b/pkgs/by-name/up/upbound/update.sh

This might be a big ask, but what do you think about rewriting this script in something like Python? That way, we can generate the JSON without relying on Nix at all and have generally more readable code.
