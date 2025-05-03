From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: actual-server: build failure on darwin aarch64 and x64
Date: Sat, 03 May 2025 09:01:09 +0000
Message-ID: <403846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403846
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

from hydra logs:
```
better-sqlite3@npm:11.9.1 couldn't be built successfully (exit code 1, logs can be found here: /private/tmp/nix-build-actual-server-25.4.0.drv-0/xfs-9a373ab7/build.log)
bcrypt@npm:5.1.1 couldn't be built successfully (exit code 1, logs can be found here: /private/tmp/nix-build-actual-server-25.4.0.drv-0/xfs-c76ad18e/build.log)
```

### Steps to reproduce

Build the package.

### Expected behaviour

Package comes out.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I don't have a darwin machine so can't debug.
As far as I was able to see by googling the error might be node-gyp and linking to native libraries, `bcrypt` and `sqlite` in this case.
But without a machine to test things, or even see the full error log, my hands are tied.

### System metadata

*na*

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@PatrickDaG 
@oddlama 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403846
