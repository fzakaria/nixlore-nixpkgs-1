From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bootstrappable OpenJdk
Date: Sun, 26 May 2024 15:38:20 +0000
Message-ID: <314873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314873
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/313216

## Issue description

Originally mentioned here:
https://github.com/NixOS/nixpkgs/pull/310466#issuecomment-2121787854

OpenJDK builds require a Java implementation, removing the Java dependency during the build has several advantages (see https://bootstrappable.org/benefits.html for more details)

As mentioned by @doronbehar ,  the Guix project already have a bootstrappable java version:

- https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/java-bootstrap.scm
- https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/java.scm

@bendlas have started [porting](https://github.com/bendlas/nixpkgs/blob/main/pkgs/development/compilers/openjdk/bootstrap-libre/default.nix) it: https://github.com/NixOS/nixpkgs/pull/310466#issuecomment-2130121677

See also:
- https://bootstrappable.org/projects/java.html
- https://bootstrappable.org/projects/java-tools.html
- https://bootstrappable.org/projects/jvm-languages.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314873
