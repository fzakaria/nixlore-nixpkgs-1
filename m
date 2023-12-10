From: "freekvh" <freekvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bottom: command not found
Date: Sun, 10 Dec 2023 20:44:54 +0000
Message-ID: <273411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273411
X-GitHub-Login: freekvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Bottom, the htop alternative does not start after it is installed (I tried rebooting as well).

### Steps To Reproduce
Steps to reproduce the behavior:
`nix-shell -p bottom`
`bottom`

For me it yields:

`bottom: command not found`

### Expected behavior
Bottom is  run (the beautiful htop alternative)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273411
