From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] ninja: 1.11.1 -> 1.12.1
Date: Thu, 18 Apr 2024 16:54:42 +0000
Message-ID: <303416.c2064548693@nixpkgs.nixlore.dev>
In-Reply-To: <303416@nixpkgs.nixlore.dev>
References: <303416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303416#issuecomment-2064548693
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hard to tell from just this sumary but if this a Musl & coreutils thing see #304856
```
FAIL: tests/shred/shred-exact.sh
# XFAIL: 0
# FAIL:  1
FAIL: tests/shred/shred-exact
FAIL tests/shred/shred-exact.sh (exit status: 1)
# XFAIL: 0
# FAIL:  1
```

@LeSuisse Looks like this exact test is failing. From `nix log /nix/store/00zxacigf1pws8gpzyqj13gwjy69va64-coreutils-9.5.drv | grep FAIL | less `
