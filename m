From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `developmentInputs` derivation attribute
Date: Thu, 21 Mar 2024 22:04:44 +0000
Message-ID: <298084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298084
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Is your feature request related to a problem? Please describe.

What prompted me to suggest this is that I wanted to allow the monado `shell.nix` to piggyback off of the fact that all the required packages for building monado are already there in `nixpkgs`. However, I would *also* like all the packages that are required for _developing_ monado to also be present in the `nixpkgs` derivation.

## Describe the solution you'd like

An additional derivation attribute, `developmentInputs`, that acts like `nativeBuildInputs` but for required or "you really shouldn't be trying to develop without this" tooling.

## Describe alternatives you've considered

Currently, the PR is storing them in `passthru.devTools`, but a standard solution would be obviously preferable.

## Additional context

- @roberth: depends on https://github.com/NixOS/nix/issues/7501

## Priorities

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298084
