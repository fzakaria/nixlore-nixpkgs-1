From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krita gmic non-functional
Date: Sun, 15 Oct 2023 07:05:13 +0000
Message-ID: <261165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261165
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
An error occurs upon selecting gmic in filter menu within krita with an open krita document, saying that the gmic plugin was not found.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Krita
2. Open new krita document
3. Open filter menu and select gmic

### Expected behavior
Gmic opens successfully

### Additional context
Another issue similar to this one was opened but seemed to be effectively dead, and I do not have the experience with nix necessary to implement the fix outlined by @sifmelcara in that issue.
(Issue #163645)

I will not have access to my Nix OS computer for a few weeks and cannot post my system's output to the bug template's info commands.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261165
