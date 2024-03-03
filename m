From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_jextract_2023-11-27_(JDK_21)_=E2=86=92_22-jextr?= =?utf-8?q?act+3-13_(2024/2/21)?=
Date: Sun, 03 Mar 2024 22:12:12 +0000
Message-ID: <293102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293102
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: jextract (jextract-unstable)
- Current version on the unstable channel: 2023-11-27
- Current version on the stable/release channel: n/a

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

As of today the current release build is `22-jextract+3-13 (2024/2/21)`  (see https://jdk.java.net/jextract/) It would be nice for the nixpkgs version to be based on JDK 22 -- which contains the final non-preview release of Java Foreign Function & Memory API (aka "Panama")

There are significant changes to `jextract` that users will want before building/launching projects that use Panama. See: https://cr.openjdk.org/~mcimadamore/panama/jextract_changes.html

I am wiling to contribute but before we can do this we'll need to build with JDK 22 (see Issue #271971)

@SharzyL @SpriteOvO

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293102
