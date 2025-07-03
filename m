From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rename `star` package to `rna-star`
Date: Thu, 03 Jul 2025 03:25:04 +0000
Message-ID: <421968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421968
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`star` 

https://github.com/NixOS/nixpkgs/blob/cafdbe221c27f3f1f4d666050972f536c89d65ab/pkgs/by-name/st/star/package.nix#L14-L15

is named `rna-star` in [repology](https://repology.org/project/rna-star/versions)
- https://github.com/NixOS/nixpkgs/pull/420855#discussion_r2181428073

after #420855 , we should consider renaming this package to `rna-star` to ensure future updates via github releases are correctly detected and to maintain consistency with repology. The name `rna-star` also provides a better indication of the specific domain in which the package is used.

---

Related

- #420249

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421968
