From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package: chkrootkit
Date: Thu, 01 Feb 2024 21:32:32 +0000
Message-ID: <285643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285643
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

some linux commands are found INFECTED,

/usr/lib and /sbin are not available in nixos

### Steps To Reproduce
Steps to reproduce the behavior:
on nixos:
1. nix-shell -p chkrootkit
2. sudo chkrootkit -q

### Expected behavior
1. not sure why i get INFECTED
2. no /usr/lib or /sbin in nixOS

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/1440852/de7ff610-d821-41af-a881-f6b350a6b72e)

### Notify maintainers

### Metadata
```console
sudo chkrootkit -q -n
Checking `basename'... INFECTED
/bin/sh
Checking `date'... INFECTED
Checking `dirname'... INFECTED
Checking `echo'... INFECTED
Checking `env'... INFECTED
/nix/store/01znf87kiw5xx1dj0f7djrnrbg84ij28-findutils-4.9.0/bin/find: ‘/usr/lib’: No such file or directory
/nix/store/01znf87kiw5xx1dj0f7djrnrbg84ij28-findutils-4.9.0/bin/find: ‘/usr/lib’: No such file or directory
/nix/store/01znf87kiw5xx1dj0f7djrnrbg84ij28-findutils-4.9.0/bin/find: ‘/sbin’: No such file or directory

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285643
