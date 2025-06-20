From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnucash
Date: Fri, 20 Jun 2025 11:48:46 +0000
Message-ID: <418414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418414
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build *gnucash* on nixpkgs commit https://github.com/NixOS/nixpkgs/commit/08f22084e6085d19bcfb4be30d1ca76ecb96fe54

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300327247/log

### Relevant log output

```console
In file included from /build/gnucash-5.11/libgnucash/backend/xml/gnc-xml-helper.h:32,
                 from /build/gnucash-5.11/libgnucash/backend/xml/gnc-account-xml-v2.cpp:33:
/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2/libxml/SAX.h:15:4: error: #warning "libxml/SAX.h is deprecated" [-Werror=cpp]
   15 |   #warning "libxml/SAX.h is deprecated"
      |    ^~~~~~~
[ 34%] Building CXX object libgnucash/backend/xml/CMakeFiles/gnc-backend-xml-utils.dir/gnc-customer-xml-v2.cpp.o
[ 34%] Building CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-commodity-sql.cpp.o
[ 34%] Building CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-customer-sql.cpp.o
[ 34%] Linking C static library libtest-core.a
[ 34%] Built target test-core
[ 34%] Building CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-employee-sql.cpp.o
In file included from /build/gnucash-5.11/libgnucash/backend/xml/gnc-xml-helper.h:32,
                 from /build/gnucash-5.11/libgnucash/backend/xml/gnc-book-xml-v2.cpp:32:
/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2/libxml/SAX.h:15:4: error: #warning "libxml/SAX.h is deprecated" [-Werror=cpp]
   15 |   #warning "libxml/SAX.h is deprecated"
      |    ^~~~~~~
In file included from /build/gnucash-5.11/libgnucash/backend/xml/gnc-xml-helper.h:32,
                 from /build/gnucash-5.11/libgnucash/backend/xml/gnc-customer-xml-v2.cpp:34:
/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2/libxml/SAX.h:15:4: error: #warning "libxml/SAX.h is deprecated" [-Werror=cpp]
   15 |   #warning "libxml/SAX.h is deprecated"
      |    ^~~~~~~
In file included from /build/gnucash-5.11/libgnucash/backend/xml/gnc-xml-helper.h:32,
                 from /build/gnucash-5.11/libgnucash/backend/xml/gnc-budget-xml-v2.cpp:29:
/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2/libxml/SAX.h:15:4: error: #warning "libxml/SAX.h is deprecated" [-Werror=cpp]
   15 |   #warning "libxml/SAX.h is deprecated"
      |    ^~~~~~~
In file included from /build/gnucash-5.11/libgnucash/backend/xml/gnc-xml-helper.h:32,
                 from /build/gnucash-5.11/libgnucash/backend/xml/gnc-commodity-xml-v2.cpp:31:
/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2/libxml/SAX.h:15:4: error: #warning "libxml/SAX.h is deprecated" [-Werror=cpp]
   15 |   #warning "libxml/SAX.h is deprecated"
      |    ^~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [libgnucash/backend/xml/CMakeFiles/gnc-backend-xml-utils.dir/build.make:95: libgnucash/backend/xml/CMakeFiles/gnc-backend-xml-utils.dir/gnc-address-xml-v2.cpp.o] Error 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`

### Notify maintainers

@rski @nevivurn 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418414
