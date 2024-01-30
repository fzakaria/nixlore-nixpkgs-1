From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] nextcloud, nextcloud-notify_push: set platforms to linux
Date: Tue, 30 Jan 2024 21:56:30 +0000
Message-ID: <284207.c1917962238@nixpkgs.nixlore.dev>
In-Reply-To: <284207@nixpkgs.nixlore.dev>
References: <284207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284207#issuecomment-1917962238
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why exactly do we need to backport `maintainers/teams: init and add helsinki-systems` (#268109, 7b6580dba42d2ec15e8b2b90fb2f1da93bd0d398)?

Also, wrong cherry-pick commit rev in that commit btw.
`(cherry picked from commit 9871162bc36198d4ab996b6fe4db726c1559adf7)` should be
`(cherry picked from commit 7b6580dba42d2ec15e8b2b90fb2f1da93bd0d398)`.

9871162bc36198d4ab996b6fe4db726c1559adf7 was your initial commit for which you didn't use `cherry-pick -x` and then force-pushed over.
