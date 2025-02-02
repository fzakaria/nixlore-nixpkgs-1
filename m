From: "klockeph" <klockeph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphical install fails: error: attribute 'fileSystems."/boot".options' already defined
Date: Sun, 02 Feb 2025 14:28:11 +0000
Message-ID: <378836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378836
X-GitHub-Login: klockeph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full log: https://termbin.com/mkiq

I'm trying to install NixOS on a separate SSD as a dual boot option next to an existing Windows 11 (on a different SSD).
My idea was to have 2 EFI partitions, one on each SSD. Maybe that is the issue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378836
