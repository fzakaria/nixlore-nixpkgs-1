From: "casaca24" <casaca24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] klong: init at 20221212
Date: Thu, 12 Sep 2024 00:43:39 +0000
Message-ID: <341279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279
X-GitHub-Login: casaca24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Klong is a programming language that uses the Array programming paradigm.

ex: generate a list of numbers (0..4) and then add(+) 1 to each element
    1+!5 = [1 2 3 4 5]

no build deps besides gcc and make

https://t3x.org/klong

- Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/341279
base-commit: 1845cf7fc68347a3501a60c0f89be60fd628d29f
