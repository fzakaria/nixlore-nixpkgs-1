From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_martin:_0.9.1_=E2=86=92_1.4.0?=
Date: Sun, 19 Nov 2023 08:13:21 +0000
Message-ID: <267315.c1817782566@nixpkgs.nixlore.dev>
In-Reply-To: <267315@nixpkgs.nixlore.dev>
References: <267315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267315#issuecomment-1817782566
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`protoc` binary needs to be patched or replaced with one from nixpkgs:
```
failed to spawn command `"/build/martin-0.10.0-vendor.tar.gz/protoc-bin-vendored-linux-aarch_64/bin/protoc"
```
