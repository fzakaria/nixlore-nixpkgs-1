From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Maintainer sorting is onerous
Date: Sun, 01 Sep 2024 17:01:29 +0000
Message-ID: <338853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338853
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

CI error when maintainer list is mis-sorted is quite convoluted and doesn't help resolve the issue:
https://github.com/NixOS/nixpkgs/actions/runs/10655483567/job/29533050926?pr=338842
```
maintainer ivarmedi (line 9072) should be listed after ivan-tkatchev, not after iv-nn (line 9017)
```
That example makes it look like `ivarmedi` is the issue when it is apparently not.

But more importantly we need a script to just sort the list.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338853
