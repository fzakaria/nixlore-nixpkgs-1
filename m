From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lua-language-server-3.13.4
Date: Tue, 24 Dec 2024 16:46:24 +0000
Message-ID: <367960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367960
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build lua-language-server-3.13.4

## Build log

Build Log
```
> bee.lua/3rd/fmt/fmt/color.h:578:13: error: no member named 'copy' in namespace 'std'; did you mean 'bcopy'?
       >   578 |       out = std::copy(emphasis.begin(), emphasis.end(), out);
       >       |             ^~~~~~~~~
       >       |             bcopy
       > /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/strings.h:71:7: note: 'bcopy' declared here
       >    71 | void     bcopy(const void *, void *, size_t) __POSIX_C_DEPRECATED(200112L);
       >       |          ^
       > In file included from bee.lua/bee/subprocess/subprocess_posix.cpp:2:
       > In file included from bee.lua/bee/nonstd/format.h:36:
       > In file included from bee.lua/3rd/fmt/fmt/xchar.h:15:
       > bee.lua/3rd/fmt/fmt/color.h:584:13: error: no member named 'copy' in namespace 'std'; did you mean 'bcopy'?
       >   584 |       out = std::copy(foreground.begin(), foreground.end(), out);
       >       |             ^~~~~~~~~
       >       |             bcopy
       > /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/strings.h:71:7: note: 'bcopy' declared here
       >    71 | void     bcopy(const void *, void *, size_t) __POSIX_C_DEPRECATED(200112L);
       >       |          ^
       > In file included from bee.lua/bee/subprocess/subprocess_posix.cpp:2:
       > In file included from bee.lua/bee/nonstd/format.h:36:
       > In file included from bee.lua/3rd/fmt/fmt/xchar.h:15:
       > bee.lua/3rd/fmt/fmt/color.h:590:13: error: no member named 'copy' in namespace 'std'; did you mean 'bcopy'?
       >   590 |       out = std::copy(background.begin(), background.end(), out);
       >       |             ^~~~~~~~~
       >       |             bcopy
       > /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/strings.h:71:7: note: 'bcopy' declared here
       >    71 | void     bcopy(const void *, void *, size_t) __POSIX_C_DEPRECATED(200112L);
       >       |          ^
       > In file included from bee.lua/bee/subprocess/subprocess_posix.cpp:2:
       > In file included from bee.lua/bee/nonstd/format.h:36:
       > In file included from bee.lua/3rd/fmt/fmt/xchar.h:15:
       > bee.lua/3rd/fmt/fmt/color.h:595:13: error: no member named 'copy' in namespace 'std'; did you mean 'bcopy'?
       >   595 |       out = std::copy(reset_color.begin(), reset_color.end(), out);
       >       |             ^~~~~~~~~
       >       |             bcopy
       > /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/strings.h:71:7: note: 'bcopy' declared here
       >    71 | void     bcopy(const void *, void *, size_t) __POSIX_C_DEPRECATED(200112L);
```
## Additional context

## Metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/73cnf2k7mji95fcflvay15pdw4skhhk5-source`
 -
## Notify maintainers
@figsoda @gepbird @sei40kr

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367960
