From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.2.4 -> 6.0.1
Date: Fri, 21 Mar 2025 16:27:31 +0000
Message-ID: <391563.c2743875192@nixpkgs.nixlore.dev>
In-Reply-To: <391563@nixpkgs.nixlore.dev>
References: <391563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391563#issuecomment-2743875192
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the PR template under "Things Done" above

> [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
>
> * [ ] (Package updates) Added a release notes entry if the change is major or breaking
> * [ ] (Module updates) Added a release notes entry if the change is significant
> * [ ] (Module addition) Added a release notes entry if adding a new NixOS module

Since this is a major version bump (5 -> 6) we should add a note in `nixos/doc/manual/release-notes/rl-2505.section.md` that people should backup first and outline any breaking changes
