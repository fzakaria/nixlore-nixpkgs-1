From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] Documentation: Remove `nix-env` from the Nixpkgs manual
Date: Thu, 02 Nov 2023 16:59:11 +0000
Message-ID: <265058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265058
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Beginners are still nudged to use `nix-env`, although that will not do what they expect or need from their Nix setup soon after.
Lots of parts in the Nixpkgs manual are quite old, from a time where declarative patterns were not as much evolved yet. Today we have more predictable alternatives, and should at the very least implicitly recommend ephemeral environments wherever possible.

This was discussed with the @nixos/documentation-team

Related: https://github.com/NixOS/nix/issues/7769

## Proposal

Remove all occurrences of `nix-env`. And you can help!

## How to help

- Check for [open PRs related to `nix-env`](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+nix-env)
- Open the [latest Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/) and search for instances of `nix-env` not being worked on yet
- Take any occurrence that seems easy enough to replace with `nix-shell`
- In a clone of the Nixpkgs repo, start the manual preview that will automatically update on changes:

  ```console
  $ cd doc
  $ nix-shell 
  [nix-shell]$ devmode
  ```
- Make the change and **work through the examples** to make sure they actually work

There may be sections that need a complete rewrite to start making sense. Ideally the change should still focus on simply avoiding `nix-env`. If you're interested in a particular topic, consider owning that piece of documentation and reworking it to be up-to-date with current best practices.

## Work done

- https://github.com/NixOS/nixpkgs/pull/258595
- https://github.com/NixOS/nixpkgs/pull/257276
- https://github.com/NixOS/nixpkgs/pull/255947
- https://github.com/NixOS/nixpkgs/pull/255131
- https://github.com/NixOS/nixpkgs/pull/257861
- https://github.com/NixOS/nixpkgs/pull/265057

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265058
