From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bind-9.18.25 (nixpkgs/master)
Date: Sun, 24 Mar 2024 07:09:19 +0000
Message-ID: <298475.c2016717420@nixpkgs.nixlore.dev>
In-Reply-To: <298475@nixpkgs.nixlore.dev>
References: <298475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298475#issuecomment-2016717420
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests succeed for me locally but they are indeed fail on hydra. This failure is probably most detailed: https://cache.nixos.org/log/cdis6xiinslvpa12zh69r1pzx4nbkdvy-bind-9.18.25.drv

Two failed tests:

```
FAIL: netmgr_test
FAIL: doh_test
```

I remember both tests to fail in the past occasionally. I'll try to reproduce locally by building a few times.

Does it fail reproducibly for you locally as well? Or sometimes it does pass?
