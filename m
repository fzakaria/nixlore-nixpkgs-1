From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk:_2.46.3_=E2=86=92_2.46.4?=
Date: Thu, 28 Nov 2024 15:46:43 +0000
Message-ID: <359662.r2468484905@nixpkgs.nixlore.dev>
In-Reply-To: <359662@nixpkgs.nixlore.dev>
References: <359662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359662#pullrequestreview-2468484905
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on aarch64-linux

```
$ nix-build -A webkitgtk_4_0 -A webkitgtk_4_1 -A webkitgtk_6_0
/nix/store/a2zfxlwyklyghmjacgv12x4qv62bi6lb-webkitgtk-2.46.4+abi=4.0
/nix/store/pjc1rs5m1jn5rc7yw1h7w4jmkbgr8bas-webkitgtk-2.46.4+abi=4.1
/nix/store/x7kl4637mz7499ipv55jmwkgbd181hpv-webkitgtk-2.46.4+abi=6.0
```

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
