From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitHub Actions does not evaluate pkgsLLVMLibc
Date: Mon, 03 Feb 2025 12:11:45 +0000
Message-ID: <379083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379083
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg-eval evaluated with aliases disabled, which was critical for preventing aliases from being used inside Nixpkgs, where they aren't supposed to be.  Example, which would have been caught by OfBorg: https://github.com/NixOS/nixpkgs/pull/363449#discussion_r1939270765.  Without this working, it's going to be very difficult to maintain our longstanding distinction between aliases and other attributes.

cc @infinisil @Mic92 @JohnRTitor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379083
