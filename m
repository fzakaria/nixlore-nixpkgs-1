From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Migrate python packages to `by-name` structure
Date: Fri, 28 Mar 2025 11:32:12 +0000
Message-ID: <393981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393981
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python modules have a long import list of nearly 20,000 lines in `pkgs/top-level/python-packages.nix`. It's even longer than the trimmed `all-packages.nix` (about 18,000 lines). We should try to reuse `by-name` architecture and migrate python packages into it, avoiding further growth of the list. The tasks are:

- [ ] Create a new directory for python modules, reusing `by-name` structure, helper functions and tools.
- [ ] Semi-automatically Migrate packages into it

And if we are fortunate enough, we could potentially do it all at once.

-----
@fabaff @mweinelt @natsukium
@infinisil @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393981
