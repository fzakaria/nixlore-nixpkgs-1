From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Mon, 22 Jan 2024 08:58:38 +0000
Message-ID: <281858.r1835930315@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#pullrequestreview-1835930315
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All tests are passing, and the dashboard seems to work now. There were a few stray broken packages (atleast on my system), like python312Packages.cryptography_40. Is there a way to limit it to being built using python 3.11 and older? Aside from that, and other suggested changes, looks good to me.

Reviewed-by: NukaDuka <NukaDuka@users.noreply.github.com>
