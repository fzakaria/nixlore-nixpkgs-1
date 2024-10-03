From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chawan: `mancha -k` doesn't find results
Date: Thu, 03 Oct 2024 06:05:48 +0000
Message-ID: <346082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346082
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`mancha -k` doesn't find results

### Steps To Reproduce
```
$ mancha -k regular
cha: Can't load man-k:regular (nothing appropriate)
```
### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
`man -k` works:
```
$ man -k regular   
bzegrep (1)          - search possibly bzip2 compressed files for a regular expression
bzfgrep (1)          - search possibly bzip2 compressed files for a regular expression
bzgrep (1)           - search possibly bzip2 compressed files for a regular expression
pam_usertype (8)     - check if the authenticated user is a system or regular account
perlfaq6 (1)         - Regular Expressions
perlre (1)           - Perl regular expressions
perlreapi (1)        - Perl regular expression plugin interface
perlrebackslash (1)  - Perl Regular Expression Backslash Sequences and Escapes
perlrecharclass (1)  - Perl Regular Expression Character Classes
perlreguts (1)       - Description of the Perl regular expression engine.
perlrequick (1)      - Perl regular expressions quick start
perlreref (1)        - Perl Regular Expressions Reference
perlretut (1)        - Perl regular expressions tutorial
regex (7)            - POSIX.2 regular expressions
zgrep (1)            - search possibly compressed files for a regular expression
```
### Notify maintainers
@jtbx

### Metadata
I'm using `chawan` from `nixos-unstable`.
I even tried bumping `chawan` to the current upstream commit.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346082
