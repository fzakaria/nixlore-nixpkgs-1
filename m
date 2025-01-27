From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: codeblocks-full: BUILD FAILURE
Date: Mon, 27 Jan 2025 18:28:18 +0000
Message-ID: <377372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377372
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Nixpkgs version: 24.11
macOS version: 15.0.1


```
error: builder for '/nix/store/pn8xmnpkwrr55wanvcrh7ng82j2ywjgx-codeblocks-full-20.03.drv' failed with exit code 2;
       last 25 log lines:
       > 3 warnings generated.
       > 1 warning generated.
       > In file included from cbworkspace.cpp:17:
       > ../../src/include/logmanager.h:40:28: warning: passing an object of reference type to 'va_start' has undefined behavior [-Wvarargs]
       >         va_start(arg_list, msg);
       >                            ^
       > ../../src/include/logmanager.h:37:39: note: parameter of type 'const wxString &' is declared here
       >     inline wxString F(const wxString &msg, ...)
       >                                       ^
       > 1 warning generated.
       > 1 warning generated.
       > In file included from ccmanager.cpp:27:
       > ../../src/include/logmanager.h:40:28: warning: passing an object of reference type to 'va_start' has undefined behavior [-Wvarargs]
       >         va_start(arg_list, msg);
       >                            ^
       > ../../src/include/logmanager.h:37:39: note: parameter of type 'const wxString &' is declared here
       >     inline wxString F(const wxString &msg, ...)
       >                                       ^
       > 1 warning generated.
       > make[3]: Leaving directory '/private/tmp/nix-build-codeblocks-full-20.03.drv-0/codeblocks-20.03/src/sdk'
       > make[2]: *** [Makefile:1109: all-recursive] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-codeblocks-full-20.03.drv-0/codeblocks-20.03/src/sdk'
       > make[1]: *** [Makefile:545: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-codeblocks-full-20.03.drv-0/codeblocks-20.03/src'
       > make: *** [Makefile:676: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/pn8xmnpkwrr55wanvcrh7ng82j2ywjgx-codeblocks-full-20.03.drv'.
```


the log:

[log.log](https://github.com/user-attachments/files/18562805/log.log)

### Steps to reproduce

add codeblocks OR codeblocksFull to your configuration.nix

rebuild.

### Expected behaviour

not supposed to have build failure.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I can install other packages. this one broken.
I am on m1 mac.

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/5kvd3cn4cld24l2cs07m4hw3hwlqq104-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377372
