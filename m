From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ceph 18.2.4 broken with cryptsetup/dmcrypt
Date: Tue, 13 Aug 2024 02:07:22 +0000
Message-ID: <334227.c2285206214@nixpkgs.nixlore.dev>
In-Reply-To: <334227@nixpkgs.nixlore.dev>
References: <334227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334227#issuecomment-2285206214
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [a backport for a commit that fixes this](https://tracker.ceph.com/issues/66393) (supposedly, haven't tested that)

@benaryorg Could you test whether the patch fixes it?

Neither I nor any NixOS tests use `ceph-volume`, so it's not so easy to test for me.

If it fixes it for you, we can merge and backport a fix quickly.

Afterwards we should also write a NixOS VM test for this, so that you're protected of this via automation!
