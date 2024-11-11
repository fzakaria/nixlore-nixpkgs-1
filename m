From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gscan2pdf : Build failed (perl5.38.2-gscan2pdf-2.13.3)
Date: Mon, 11 Nov 2024 09:46:53 +0000
Message-ID: <355168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355168
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
error: builder for '/nix/store/ayr4brjw49qr00grplrsk56k9qj98f6n-perl5.38.2-gscan2pdf-2.13.3.drv' failed with exit code 2;
       last 10 log lines:
       > Test Summary Report
       > -------------------
       > t/1604_import_multipage_DjVu.t              (Wstat: 65280 (exited 255) Tests: 3 Failed: 1)
       >   Failed test:  3
       >   Non-zero exit status: 255
       >   Parse errors: Bad plan.  You planned 2 tests but ran 3.
       > Files=244, Tests=1187, 406 wallclock secs ( 1.39 usr  0.64 sys + 186.81 cusr 137.03 csys = 325.87 CPU)
       > Result: FAIL
       > Failed 1/244 test programs. 1/1187 subtests failed.
       > make: *** [Makefile:935: test_dynamic] Error 255
       For full logs, run 'nix log /nix/store/ayr4brjw49qr00grplrsk56k9qj98f6n-perl5.38.2-gscan2pdf-2.13.3.drv'.
```

[log.txt](https://github.com/user-attachments/files/17700389/log.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355168
