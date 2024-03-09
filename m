From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slither is broken due to eth-utils version 4
Date: Sat, 09 Mar 2024 03:55:09 +0000
Message-ID: <294418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294418
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Slither requires eth-utils 2 or 3 and only v4 is provided in nixpkgs currently.

### Steps To Reproduce

Can see failing CI here https://github.com/rainlanguage/rain.interpreter/actions/runs/8211912787/job/22461475436?pr=179#step:8:31

### Expected behavior

Slither should build and run.

### Notify maintainers

@arcz 
@fabaff 
@hellwolf

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294418
