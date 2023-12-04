From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: jdk22 (OpenJDK 22)
Date: Mon, 04 Dec 2023 03:56:03 +0000
Message-ID: <271971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271971
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

OpenJDK 22 was released on 19-MAR-2024. The OpenJDK project has been releasing Early Access (EA) binaries for many months now. It would be nice to be able to install OpenJDK 22 as a Nix package and also to begin development of dependent Nix packages (e.g. [jextract](https://github.com/NixOS/nixpkgs/issues/293102))

**Metadata**

* homepage URL: https://jdk.java.net/22/
* source URL: https://github.com/openjdk/jdk (update: https://github.com/openjdk/jdk22 is open now)
* license: GPL with Classpath Exception
* platforms: unix, linux, darwin, others

I'm fairly new to Nix (but loving it so far) so I'm not 100% sure this whether this should be a "new package request" (as Nix keeps multiple versions of OpenJDK available as different packages) or a "package update request" (since jdk22 is an updated version of jdk21.)  If I need to change this or anything else in the issue please let me know and I will try to fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271971
