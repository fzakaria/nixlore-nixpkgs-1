From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hamlib_4: 4.5.5 -> 4.6
Date: Wed, 08 Jan 2025 21:43:02 +0000
Message-ID: <372230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372230
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Updates performed
- Version update

###### To inspect upstream changes

###### Impact

**Checks done**

---

- built on NixOS
- The tests defined in `passthru.tests`, if any, passed
- found 4.6 with grep in /nix/store/312zvhq4v5bdrd8b49ik3nk09p4s6v4m-hamlib-4.6
- found 4.6 in filename of file in /nix/store/312zvhq4v5bdrd8b49ik3nk09p4s6v4m-hamlib-4.6

---

**Rebuild report** (if merged into master) (click to expand)
```
1 total rebuild path(s)

1 package rebuild(s)

First fifty rebuilds by attrpath
hamlib_4
```
**Instructions to test this update** (click to expand)
---

Build yourself:
```
nix-build -A hamlib_4 https://github.com/MarcFontaine/nixpkgs/archive/c0ecfd748d27306a1aa3d9c3eb9b214b23a62620.tar.gz
```
Or:
```
nix build github:MarcFontaine/nixpkgs/c0ecfd748d27306a1aa3d9c3eb9b214b23a62620#hamlib_4
```
After you've downloaded or built it, look at the files and if there are any, run the binaries:
```
ls -la /nix/store/312zvhq4v5bdrd8b49ik3nk09p4s6v4m-hamlib-4.6
ls -la /nix/store/312zvhq4v5bdrd8b49ik3nk09p4s6v4m-hamlib-4.6/bin
```
---

### Pre-merge build results

NixPkgs review skipped

---

###### Maintainer pings

cc @relrod for [testing](https://github.com/ryantm/nixpkgs-update/blob/main/doc/nixpkgs-maintainer-faq.md#r-ryantm-opened-a-pr-for-my-package-what-do-i-do).

> [!TIP]
> As a maintainer, if your package is located under `pkgs/by-name/*`, you can comment **`@NixOS/nixpkgs-merge-bot merge`** to automatically merge this update using the [`nixpkgs-merge-bot`](https://github.com/NixOS/nixpkgs-merge-bot).

---

Add a :+1: [reaction] to [pull requests you find important].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/372230
base-commit: 807d4c28caa66f2bef133054155e9c367b981e20
