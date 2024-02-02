From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ark can't password protect zip files
Date: Fri, 02 Feb 2024 03:29:01 +0000
Message-ID: <285694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285694
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Creating a password-protected .zip file via ark is impossible.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open ark
1. Click **New Archive...**
1. Set **Type:** to **Zip archive**
1. Set **Password** and **Verify** under **Password Protection** to `aaaa`
1. Fill in other necessary fields
1. Add a file
  * Note that it's not encrypted. Encrypted files are italicised in ark.
1. Close ark
1. Extract the zip in another application, e.g. 7zz
  * Note that no password was asked for!

### Expected behavior

Setting a password for a zip should password-protect it.

### Screenshots


### Additional context

Same versions of libzip and ark work as expected on Arch Linux.
Tested using `libsForQt5.ark` on the current `master` branch of nixpkgs.
Creating a pw-protected .7z archive works, so just an issue with .zip files.

### Notify maintainers

@ttuegel for ark

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285694
