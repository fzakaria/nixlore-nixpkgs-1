From: "0xCCF4" <0xCCF4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aegan, aegyptus, akkadian, assyrian, eemusic, maya, symbola, unidings
Date: Thu, 05 Sep 2024 09:44:45 +0000
Message-ID: <339757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339757
X-GitHub-Login: 0xCCF4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build one of the packages [aegan, aegyptus, akkadian, assyrian, eemusic, maya, symbola, unidings]

### Build log
```
trying https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/Textfonts.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:04 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: builder for ... failed with exit code 1;
       last 7 log lines:
       >
       > trying https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/Textfonts.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:04 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
```
### Additional context

https://dn-works.com/ seems to have stopped serving the font files.
I checked for each packages in [aegan, aegyptus, akkadian, assyrian, eemusic, maya, symbola, unidings] and observed the same behavior.

### Notify maintainers

No maintainer is listed for the packages.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11.20240828.71e91c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/887hpp8a2i99n9jjwcvz6qkhhhqsvzkg-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339757
