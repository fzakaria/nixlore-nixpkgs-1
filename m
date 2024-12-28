From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: 23.1std.0.991 -> 23.1std.1.993
Date: Sat, 28 Dec 2024 19:09:12 +0000
Message-ID: <368826.r2524786158@nixpkgs.nixlore.dev>
In-Reply-To: <368826@nixpkgs.nixlore.dev>
References: <368826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368826#pullrequestreview-2524786158
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build & tests passed:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A quartus-prime-lite.tests
/nix/store/r7hjlhx81wyfxpd5gsrcf11jdb2l979v-quartus-prime-lite-test-build-sof
/nix/store/gal291cp0574kf9ml66s854qs7cxja13-quartus-prime-lite-test-questa-encrypted-model
```

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
