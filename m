From: "CheezuzCrust" <CheezuzCrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zapzap
Date: Sat, 19 Oct 2024 05:46:39 +0000
Message-ID: <349696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349696
X-GitHub-Login: CheezuzCrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build zapzap 5.3.1 (on nixpkgs unstable, add it to your environment.packages and do nixos-rebuild)

### Build log
```
error: builder for '/nix/store/0nhmnczybdkh8xbhrdkr8nfrhbm15yvr-python3.12-pyqt6-6.7.0.dev2404081550.drv' failed with exit code 1;
       last 25 log lines:
       > make[1]: *** [Makefile:2474: sipQtCoreQXmlStreamEntityDeclaration.o] Error 1
       > make[1]: *** [Makefile:2488: sipQtCoreQXmlStreamNamespaceDeclaration.o] Error 1
       > /build/tmp8o3m4ejn/QtCore/sipQtCoreQXmlStreamNotationDeclaration.cpp: In function ‘PyObject* slot_QXmlStreamNotationDeclaration___ne__(PyObject*, PyObject*)’:
       > /build/tmp8o3m4ejn/QtCore/sipQtCoreQXmlStreamNotationDeclaration.cpp:130:71: error: ‘class QXmlStreamNotationDeclaration’ has no member named ‘operator!=’
       >   130 |             sipRes = sipCpp->::QXmlStreamNotationDeclaration::operator!=(*a0);
       >       |                                                                       ^~
       > /build/tmp8o3m4ejn/QtCore/sipQtCoreQXmlStreamNotationDeclaration.cpp: In function ‘PyObject* slot_QXmlStreamNotationDeclaration___eq__(PyObject*, PyObject*)’:
       > /build/tmp8o3m4ejn/QtCore/sipQtCoreQXmlStreamNotationDeclaration.cpp:159:71: error: ‘class QXmlStreamNotationDeclaration’ has no member named ‘operator==’
       >   159 |             sipRes = sipCpp->::QXmlStreamNotationDeclaration::operator==(*a0);
       >       |                                                                       ^~
       > make[1]: *** [Makefile:2481: sipQtCoreQXmlStreamNotationDeclaration.o] Error 1
       > /build/tmp8o3m4ejn/QtCore/sipQtCoreQXmlStreamAttribute.cpp: In function ‘PyObject* slot_QXmlStreamAttribute___ne__(PyObject*, PyObject*)’:
       > /build/tmp8o3m4ejn/QtCore/sipQtCoreQXmlStreamAttribute.cpp:211:61: error: ‘class QXmlStreamAttribute’ has no member named ‘operator!=’
       >   211 |             sipRes = sipCpp->::QXmlStreamAttribute::operator!=(*a0);
       >       |                                                             ^~
       > /build/tmp8o3m4ejn/QtCore/sipQtCoreQXmlStreamAttribute.cpp: In function ‘PyObject* slot_QXmlStreamAttribute___eq__(PyObject*, PyObject*)’:
       > /build/tmp8o3m4ejn/QtCore/sipQtCoreQXmlStreamAttribute.cpp:240:61: error: ‘class QXmlStreamAttribute’ has no member named ‘operator==’
       >   240 |             sipRes = sipCpp->::QXmlStreamAttribute::operator==(*a0);
       >       |                                                             ^~
       > make[1]: *** [Makefile:2495: sipQtCoreQXmlStreamAttribute.o] Error 1
       > make[1]: Leaving directory '/build/tmp8o3m4ejn/QtCore'
       > make: *** [Makefile:68: sub-QtCore-make_first-ordered] Error 2
       > _in_process.py: 'make' failed returning 2
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/0nhmnczybdkh8xbhrdkr8nfrhbm15yvr-python3.12-pyqt6-6.7.0.dev2404081550.drv'.
error: 1 dependencies of derivation '/nix/store/ypxw6ffp8mcm8jwg19mipfri7n79rlvs-zapzap-5.3.1.drv' failed to build

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.11 (Vicuna), 24.11.20241016.5785b6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/w7nfn4lcfisddz14b0y8n05rjf0dl5lq-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349696
