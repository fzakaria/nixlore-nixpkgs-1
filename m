From: "TheDevMinerTV" <TheDevMinerTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: FreeCAD for Darwin
Date: Fri, 11 Oct 2024 15:45:08 +0000
Message-ID: <347947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347947
X-GitHub-Login: TheDevMinerTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

FreeCAD exists for Linux in nixpkgs, but the Darwin builds are unsupported and `pyside2` is marked as broken on Darwin. `Coin` also doesn't compile on Darwin.

coin compile error
```
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:68:60: error: expected identifier or '{'
typedef const GLubyte * (APIENTRY *gluErrorString_t)(GLenum);
                                                           ^
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:68:61: error: expected ')'
typedef const GLubyte * (APIENTRY *gluErrorString_t)(GLenum);
                                                            ^
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:68:53: note: to match this '('
typedef const GLubyte * (APIENTRY *gluErrorString_t)(GLenum);
                                                    ^
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:69:43: error: use of undeclared identifier 'GLenum'; did you mean 'enum'?
typedef GLint (APIENTRY *gluScaleImage_t)(GLenum, GLsizei, GLsizei, GLenum, const void *, GLsizei, GLsizei, GLenum, GLvoid *);
                                          ^~~~~~
                                          enum
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:69:9: error: unknown type name 'GLint'
typedef GLint (APIENTRY *gluScaleImage_t)(GLenum, GLsizei, GLsizei, GLenum, const void *, GLsizei, GLsizei, GLenum, GLvoid *);
        ^
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:69:49: error: expected identifier or '{'
typedef GLint (APIENTRY *gluScaleImage_t)(GLenum, GLsizei, GLsizei, GLenum, const void *, GLsizei, GLsizei, GLenum, GLvoid *);
                                                ^
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:69:60: error: unknown type name 'GLsizei'
typedef GLint (APIENTRY *gluScaleImage_t)(GLenum, GLsizei, GLsizei, GLenum, const void *, GLsizei, GLsizei, GLenum, GLvoid *);
                                                           ^
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:69:69: error: unknown type name 'GLenum'; did you mean 'enum'?
typedef GLint (APIENTRY *gluScaleImage_t)(GLenum, GLsizei, GLsizei, GLenum, const void *, GLsizei, GLsizei, GLenum, GLvoid *);
                                                                    ^~~~~~
                                                                    enum
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:69:75: error: expected identifier or '{'
typedef GLint (APIENTRY *gluScaleImage_t)(GLenum, GLsizei, GLsizei, GLenum, const void *, GLsizei, GLsizei, GLenum, GLvoid *);
                                                                          ^
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:69:91: error: unknown type name 'GLsizei'
typedef GLint (APIENTRY *gluScaleImage_t)(GLenum, GLsizei, GLsizei, GLenum, const void *, GLsizei, GLsizei, GLenum, GLvoid *);
                                                                                          ^
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:69:100: error: unknown type name 'GLsizei'
typedef GLint (APIENTRY *gluScaleImage_t)(GLenum, GLsizei, GLsizei, GLenum, const void *, GLsizei, GLsizei, GLenum, GLvoid *);
                                                                                                   ^
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:69:109: error: unknown type name 'GLenum'; did you mean 'enum'?
typedef GLint (APIENTRY *gluScaleImage_t)(GLenum, GLsizei, GLsizei, GLenum, const void *, GLsizei, GLsizei, GLenum, GLvoid *);
                                                                                                            ^~~~~~
                                                                                                            enum
/tmp/nix-build-coin-4.0.3.drv-0/source/src/glue/GLUWrapper.h:69:115: error: expected identifier or '{'
typedef GLint (APIENTRY *gluScaleImage_t)(GLenum, GLsizei, GLsizei, GLenum, const void *, GLsizei, GLsizei, GLenum, GLvoid *)
```
**Metadata**

homepage URL: https://freecadweb.org/
source URL: https://github.com/FreeCAD/FreeCAD
license: GPLv2
platforms: unix, linux, darwin, ... Windows, Linux, Mac

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347947
