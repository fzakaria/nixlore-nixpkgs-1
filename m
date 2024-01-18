From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Thu, 18 Jan 2024 23:09:13 +0000
Message-ID: <281858.c1899361864@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899361864
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We likely want to merge this anyway, because it fixes the build of Ceph and packages that depend on it.

---

But the tests still fail because the Python versions recently upgraded in nixpkgs `master` introduce this issue.

Maybe we can add back some older Python libraries that Ceph can use until this is fixed?
