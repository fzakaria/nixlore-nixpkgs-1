From: "shyuen" <shyuen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_Update_XPDF_version_from_4.04_=E2=86=92_4.05?=
Date: Wed, 14 Feb 2024 18:57:16 +0000
Message-ID: <288848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288848
X-GitHub-Login: shyuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XPDF updated their version from 4.04 → 4.05 and seem to have broken the download URL to the older version.

```
error: builder for '/nix/store/6jva7qw323sr484gzx2rcknr49s2dzzl-source.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://dl.xpdfreader.com/xpdf-4.04.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   280    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/6jva7qw323sr484gzx2rcknr49s2dzzl-source.drv'
```

https://dl.xpdfreader.com/xpdf-4.04.tar.gz returns a 404, but https://dl.xpdfreader.com/xpdf-4.05.tar.gz works

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288848
