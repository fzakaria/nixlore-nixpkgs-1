From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] OWNERS: Change ownership of pkgs-lib
Date: Mon, 13 Jan 2025 21:27:32 +0000
Message-ID: <373558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373558
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to pass off maintainership of `pkgs-lib` and therefore `pkgs.formats` to others, so that I can focus on other things. There aren't a lot of PRs for that part of the code, but it adds up.

Here I'm proposing @Stunkymonkey and @h7x4 based on past engagement, let me know if you're okay with that!

Overall I recommend following the [lib PR guidelines](https://github.com/NixOS/nixpkgs/tree/master/lib#pr-guidelines) for maintenance. Note that:
- The [docs](https://nixos.org/manual/nixos/stable/#sec-settings-nix-representable) are easy to forget to update since they're far away from the code (ideally that would be improved).
- Make sure that formats only have `generate`, `type` and optionally `lib` as defined in the docs.

And you're always welcome to ask me if you're unsure about something.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373558
base-commit: 8c61ee81a51e85eaa1d42cb9f2f99eb23840c1e8
