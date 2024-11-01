From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: stalwart-mail.webadmin
Date: Fri, 01 Nov 2024 13:38:44 +0000
Message-ID: <352874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352874
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build .#stalwart-mail.webadmin`

### Build log

```
error: builder for '/nix/store/snfda1ymaya1m3lygfd602iqlwnm7njf-webadmin-0.1.17.drv' failed with exit code 1;
       last 10 log lines:
       > error from build pipeline
       >
       > Caused by:
       >     0: error from asset pipeline
       >     1: couldn't find application wasm-bindgen
       > Error: error from build pipeline
       >
       > Caused by:
       >     0: error from asset pipeline
       >     1: couldn't find application wasm-bindgen
```

__Full log__: https://gist.github.com/pacien/c1c93a36f6af51496ae75e53217b9ed7


### Additional context

/

### Notify maintainers

@onny @Shawn8901 


### Metadata

Failing on master at 'github:NixOS/nixpkgs/807e9154dcb16384b1b765ebe9cd2bba2ac287fd'.


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352874
