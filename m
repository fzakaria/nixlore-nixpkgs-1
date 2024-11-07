From: "ravnoor" <ravnoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mariadb_114, mariadb_110 and mariadb_106
Date: Thu, 07 Nov 2024 16:56:04 +0000
Message-ID: <354272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354272
X-GitHub-Login: ravnoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *mariadb_114*

### Build log
```
nix log /nix/store/vkvm2kwvcf25drcanfl6l68rrwfdmh3l-mariadb-11.4.3.tar.gz.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/vkvm2kwvcf25drcanfl6l68rrwfdmh3l-mariadb-11.4.3.tar.gz.drv^*'

trying https://downloads.mariadb.com/MariaDB/mariadb-11.4.3/source/mariadb-11.4.3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download mariadb-11.4.3.tar.gz from any mirror

```
### Additional context

The mariadb source URL is probably stale or outdated. I can confirm the source tarballs for `mariadb_114` , `mariadb_110` and `mariadb_106` are not available at [https://downloads.mariadb.com/MariaDB/](https://downloads.mariadb.com/MariaDB/). `mariadb_105` source tarballs are available and does not return a 404 error.

### Notify maintainers

@ajs124 @dasJ @Conni2461 @thoughtpolice

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.05 (Uakari), 24.05.20241104.d063c1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354272
