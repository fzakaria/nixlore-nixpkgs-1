From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_abuse_0.8_=E2=86=92_0.9.1?=
Date: Sun, 11 Feb 2024 11:36:09 +0000
Message-ID: <287934.c1937615200@nixpkgs.nixlore.dev>
In-Reply-To: <287934@nixpkgs.nixlore.dev>
References: <287934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287934#issuecomment-1937615200
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for pinging me! I prepared a [draft commit](https://github.com/iblech/nixpkgs/pull/new/patch-abuse-0.9.1). But I cannot fully test it as I'm currently at a machine without sound. Can you test whether everything works as expected, including gfx effects and music? You can do so with the following incantation:

```nix-shell -I nixpkgs=https://github.com/iblech/nixpkgs/archive/patch-abuse-0.9.1.tar.gz -p abuse```
