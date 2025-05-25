From: "jrochel" <jrochel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocaml${ocaml.version}-findlib: fetchurl server is down
Date: Sun, 25 May 2025 22:42:27 +0000
Message-ID: <410942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410942
X-GitHub-Login: jrochel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `default.nix` file lists the following URL for downloading the package sources:
```
    url = "http://download.camlcity.org/download/findlib-${version}.tar.gz";
```
The server http://camlcity.org/ has been unreachable for three days now:
```
504 Gateway Time-out
nginx/1.14.2
```

### Steps to reproduce

Run anything with dependency `findlib`.


### Expected behaviour

Should download and build findlib

### Screenshots

_No response_

### Relevant log output

```console
-> installed lablgtk3-sourceview3.3.1.1
[ERROR] Failed to get sources of ocamlfind.1.9.1: curl error code 504
-> retrieved ocamlgraph.2.0.0  (https://github.com/backtracking/ocamlgraph/releases/download/2.0.0/ocamlgraph-2.0.0.tbz)
```

### Additional context

_No response_

### System metadata

I can't say as it is running on a CI but it frankly doesn't matter.

### Notify maintainers

@maggesi 
@vbmithr 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410942
