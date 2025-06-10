From: "xtian" <xtian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clickhouse: fails to launch on aarch64-darwin
Date: Tue, 10 Jun 2025 20:34:44 +0000
Message-ID: <415690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415690
X-GitHub-Login: xtian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`clickhouse` terminates with uncaught exception regardless of arguments

### Steps to reproduce

- `nix-shell -p clickhouse`
- `clickhouse`

### Expected behaviour

Prints available commands

### Screenshots

_No response_

### Relevant log output

```console
~% nix-shell -p clickhouse                                                                                                                                                

[nix-shell:~]$ clickhouse
libc++abi: terminating due to uncaught exception of type std::bad_alloc: std::bad_alloc
Abort trap: 6

[nix-shell:~]$ which clickhouse
/nix/store/0k8d2sk4m5s141v167j17jxl7sp0926b-clickhouse-25.3.3.42/bin/clickhouse
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/shgjjmqr3hfy50dd1xlxf4hzdz1fl0v2-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415690
