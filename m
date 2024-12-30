From: "M4RC3L05" <M4RC3L05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error on tab completion for mise
Date: Mon, 30 Dec 2024 19:44:09 +0000
Message-ID: <369472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369472
X-GitHub-Login: M4RC3L05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Currently tab completion for mise in both fish shell and bash errors out with:
```cmd
Error:   × Invalid usage config
thread 'main' panicked at std/src/io/mod.rs:1848:21:
a formatting trait implementation returned an error when the underlying stream did not
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. input `mise`
2. press tab
3. it errors out

## Expected behavior
I would expect it to be able to autocomplete without error

## Screenshots

none.

## Additional context

It seems that this is related with the usage version that the mise package uses: https://github.com/jdx/mise/discussions/3832

This should be a matter of updating the usage packages to a newer version??

Currently i am able to circumvent this issue by generating the completions for bash and fish manually with `mise completion` and install `usage` with mise.

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7-arch1-1, EndeavourOS, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/home/main/.nix-defexpr/channels/nixpkgs`
```

## Notify maintainers

@konradmalik 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369472
