From: "GitMensch" <GitMensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_GnuCOBOL_3.1.2_=E2=86=92_3.2?=
Date: Wed, 20 Dec 2023 15:25:29 +0000
Message-ID: <275665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275665
X-GitHub-Login: GitMensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: gnu-cobol
- Latest released version: 3.1.2
- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

You possibly want to check [Adélie's version upgrade](https://git.adelielinux.org/adelie/packages/-/commit/21fe3ef399c25f030d6657e83cc635335f3a9f40), which also includes two upstream patches

Furthermore I'd highly suggest to:
* rename the package to gnucobol (the other "common" package manager who had that with an included dash was brew, and it was renamed there, too)
* use the official gnu download (or its mirror system) instead of the private-company sourceforge
* change the URL
* possibly download and verify the signature too
* for testing possibly include the NIST testsuite (and run `make test`, which will download by wget/curl if the NIST testsuite data is not available already)
* replace patching the testsuite source ".at" by patching the generated testsuite script for anything that should be skipped

All of those can be seen in the files from the referenced commit above.
There are possibly parts in the list above that should be moved out to a separate issue - feel free to do so.

**Notify maintainers**
@ericsagnes @lovesegfault 

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275665
