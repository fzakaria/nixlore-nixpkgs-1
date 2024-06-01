From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tigerjython: init at 2.39
Date: Sat, 01 Jun 2024 13:55:53 +0000
Message-ID: <316431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adding new package TigerJython https://tigerjython.ch/

TigerJython offers everything you need to go from programming beginner to professional. You will find a wide variety of tutorials and can get started right away in programming environments specially developed for you. 

TigerJython runs on the Java Virtual Machine (JVM), although we also offer the browser-based online solution [WebTigerJython](https://webtigerjython.ethz.ch) and [WebTigerPython](https://webtigerpython.ethz.ch). The design and development of TigerJython follow the guidelines of simplicity, understandability, and—naturally—Python's battery included philosophy with an extensive set of libraries.

## Things done

Taking the existing .tar.gz file from https://tigerjython.ch/en/products/download wrapping it to run the .jar file using the current stable JRE.

There are no dependencies introduced - just wrapping a jar for convenience.

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I run ```nix-build -A tigerjython``` and then ```/nix/store/...-tigerjython-2.39/bin/tigerjython``` successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/316431
base-commit: 07a733a8b9018dac6b62c5f5493270c89b65e75c
