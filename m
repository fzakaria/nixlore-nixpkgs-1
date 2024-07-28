From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Try to rewrite emacs packages updater.
Date: Sun, 28 Jul 2024 08:17:36 +0000
Message-ID: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to rewrite the emacs packages updater in pure emacs lisp without third party dependencies. 

But I have less time to fix it recently. 
Therefore, I public my code here and hope someone could make it as a pr.

[source code](https://github.com/Vonfry/nixpkgs/tree/rewrite-emacs-packages-updater)

**Goals**
1. Get rid of the inactive emacs2nix project.
2. Only use emacs builtin functions to reduce maintance costs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330595
