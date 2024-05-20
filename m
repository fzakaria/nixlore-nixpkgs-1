From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build OpenJDK with Clang (and for darwin)
Date: Mon, 20 May 2024 19:28:20 +0000
Message-ID: <313213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313213
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/313216


## Issue description

According to [Building the JDK](https://openjdk.org/groups/build/doc/building.html), OpenJDK can be build with clang. Currently, OpenJDK is compiled only for linux, on darwin `jdk` is just an alias for the `zulu` JDK.

I'm not sure, but I think compiling OpenJDK with clang could help us with the darwin build, allowing us to potentially remove `zulu` from nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313213
