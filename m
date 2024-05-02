From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nwjs 0.85: process_memory_range.cc(75) read out of range
Date: Thu, 02 May 2024 16:43:46 +0000
Message-ID: <308565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308565
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running nwjs 0.85 produces the error:` [0502/121840.734560:ERROR:process_memory_range.cc(75)] read out of range`
The nwjs process then segfaults producing a coredump.

### Steps To Reproduce

I created a Nix flake to reproduce this issue (https://github.com/emmanuelrosa/nixpkgs-nwjs-0.85-issue). Steps to reproduce the behavior:

1. `nix run github:emmanuelrosa/nixpkgs-nwjs-0.85-issue#hello-nwjs-0_85`

### Expected behavior

I expect nwjs to display the requested application, without crashing after a short moment. The expected behavior can be reproduced with the command:  `nix run github:emmanuelrosa/nixpkgs-nwjs-0.85-issue#hello-nwjs-0_84`

### Notify maintainers

@mikaelfangel

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.8, NixOS, 24.05 (Uakari), 24.05.20240430.d50a896`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/hc9bn49zf76y1ssz4bhj6jzijmz3mvf3-source`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308565
