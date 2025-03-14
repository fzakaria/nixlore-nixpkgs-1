From: "L0L1P0P1" <L0L1P0P1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need help for packaging python312Packages.manimgl
Date: Fri, 14 Mar 2025 12:40:53 +0000
Message-ID: <389801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389801
X-GitHub-Login: L0L1P0P1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. I tried packaging [manimgl](https://github.com/3b1b/manim/) which is the original version of manim that is not in nixpkgs. This version has a better OpenGL rendering implementation so because of that I packaged it. ([Link to the draft PR](https://github.com/NixOS/nixpkgs/pull/389779)) 

Sadly I ran to a few issues:

1. For Checking phase I had to comment out all checks and disable them all because they wouldn't pass but the program works flawlessly.
2. This package uses libGL and it needs to be included in the LD_LIBRARY_PATH but i couldn't include it inside the package and had to link libGL via a devshell after building. Is there a way to fix it or it is an acceptable thing. 

I would appreciate any help on this.

P.S. This is my first time contributing to a large project such as nixpkgs, so excuse me if I make any mistakes or if my approach isn't perfect. I'm still learning and would greatly appreciate any feedback or guidance to improve my contribution!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389801
