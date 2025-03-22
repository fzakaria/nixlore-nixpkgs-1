From: "spdegabrielle" <spdegabrielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Racket compiler incorrectly filed under interpreters pkgs/development/interpreters/racket
Date: Sat, 22 Mar 2025 18:50:21 +0000
Message-ID: <392174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392174
X-GitHub-Login: spdegabrielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Racket compiler incorrectly (see references below) filed under interpreters pkgs/development/interpreters/racket

The Racket package should be moved to pkgs/development/compilers/racket

Why is this important?  Racket is a small open source language project, and communicating the nature of the implementation clearly helps potential users evaluate its suitability to their needs. 

Disinformation like this is a disservice to NixOS users evaluation tools for their needs.

references 
https://docs.racket-lang.org/reference/compiler.html#:~:text=Racket%20programs%20and%20expressions%20are,and%20on%2Dthe%2Dfly.

https://docs.racket-lang.org/reference/implementations.html


Noticed this following #386715

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392174
