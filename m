From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] windsurf: 1.7.2 -> 1.8.2
Date: Wed, 07 May 2025 19:43:59 +0000
Message-ID: <405036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405036
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump

## Changelog

## 1.8.0

* Teams: Windsurf Reviews
  * Team admins can install a Github app for code review and PR title/description edits
  * Available to Teams and Enterprise SAAS for 500 reviews/month
* Teams: Conversation Sharing
  * Team users can generate a shareable URL to a Cascade conversation
  * Only fellow team members can access this URL
  * Available to Teams and Enterprise SaaS
* Teams: Knowledge
  * Team admins can connect their Google account and curate relevant Google Docs
  * Team members will be able to @mention these docs, and Cascade can retrieve them
  * Available to Teams and Enterprise SaaS
* Teams Deploys
  * Teams users can connect their Netlify account via Windsurf settings
  * Deploy apps through Cascade directly to your Netlify team for full control
  * Supports team-specific settings like SSO, custom domains, and more through the Netlify dashboard
  * Team admins can manage Deploy permissions and settings for their team.
* Teams Analytics
  * Teams users get a refreshed analytics dashboard for their team
  * Includes new Cascade analytics such as messages sent, total tool calls, model usage, and more
* Misc
  * Upgrade to VS Code 1.99.1

## 1.8.2

* Custom Workflows
  * You can create “workflows”, saved prompts that Cascade can follow
  * Workflows can be invoked via slash command
  * Cascade can help create and edit workflows
  * Workflow files are saved in the workspace, under .windsurf/workflows
* File-Based Rules
  * You can create granular rules files that are always on, @mention-able, requested by Cascade, or attached to file globs
  * Rules files are saved in the workspace, under .windsurf/rules
* Simultaneous Cascades
  * Allow Cascade to keep running when switching to another conversation
  * Add support for switching between conversations via a dropdown menu or keyboard shortcuts
* Cascade Plugins
  * New panel in Cascade for managing MCP Servers
  * Easier one-click uninstall and install
  * Easier search
* MCP now has MCP resources and multimodel responses
  * More MCP Server options coming soon
* Fixes
  * Fixed tool call errors for users with disabled telemetry
  * Fixed crashes around workspace conversation

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405036
base-commit: 1231fc5094ee2d06a9149478b0391ce71e9120b1
