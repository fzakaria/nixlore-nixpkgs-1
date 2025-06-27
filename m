From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cplex: consider requireFile
Date: Fri, 27 Jun 2025 09:31:22 +0000
Message-ID: <420480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420480
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Context
The cplex package by IBM is a proprietary package which is not freely distributed. The [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#requirefile) has a specific "fetcher" for this in mind. 

This package does at the moment use its own implementation for this, requiring either a change in the `nix.conf` file or an impure path on the filesystem. I use the package in a dev shell which might be used by other users so both options don't strike me as particularly good. 

## Question
Is it possible to migrate to the `requireFile` fetcher instead? It seems to be created with packages like this in mind.

## Notify maintainers

@bfortz 

Note for maintainers: Please tag this issue in your pull request description. (i.e. Resolves #ISSUE.)

## Is this issue important to you?

Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420480
