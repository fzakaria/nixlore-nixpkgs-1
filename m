From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Remove old / unused JDK derivations
Date: Mon, 20 May 2024 19:27:44 +0000
Message-ID: <313208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313208
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/313216

## Issue description


Currently, we have multiple JDK flavors:

- OpenJDK
- AdoptOpenJDK
- OracleJDK
- Temurin
- Zulu
- GraalVM
- JetBrains JDK
- Corretto

There might be others as well. Please let me know if I missed anything.

With the goal of simplifying the JDK infrastructure on nixpkgs, I suggest:

- Removing AdoptOpenJDK
- Hiding all the `openjdkXX-bootstrap` packages from the top level

Can we also remove OracleJDK? I'm not sure if it's needed anymore.

I also believe we could remove Zulu if we are able to compile OpenJDK forDarwin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313208
