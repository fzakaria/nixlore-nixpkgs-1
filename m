From: "tsssni" <tsssni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openvdb (template error on darwin)
Date: Wed, 16 Apr 2025 00:54:02 +0000
Message-ID: <399029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399029
X-GitHub-Login: tsssni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

build openvdb

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
/tmp/nix-build-openvdb-12.0.0.drv-0/source/openvdb/openvdb/../openvdb/tree/NodeManager.h:331:31: error: a template argument list
 is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
  331 |                 OpT::template eval(mNodeOp, it);
      |                               ^
/tmp/nix-build-openvdb-12.0.0.drv-0/source/openvdb/openvdb/../openvdb/tree/NodeManager.h:351:31: error: a template argument list
 is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
  351 |                 OpT::template eval(mNodeOp, it);
      |                               ^
/tmp/nix-build-openvdb-12.0.0.drv-0/source/openvdb/openvdb/../openvdb/tree/NodeManager.h:376:31: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
  376 |                 OpT::template eval(*mNodeOp, it);
      |                               ^
```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/zd0x43g1jcav0xy0k6q9pdhy3bvif77n-source`

### Notify maintainers

@guibou 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399029
