From: "ajbt200128" <ajbt200128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_Semgep_1.69.0_=E2=86=92_1.69.0_Flake?=
Date: Mon, 22 Apr 2024 21:51:45 +0000
Message-ID: <306112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306112
X-GitHub-Login: ajbt200128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: Semgrep
- Latest released version: 1.69.0

- Current version on the unstable channel: 1.69.0
- Current version on the stable/release channel: 1.37.0

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@06kellyjac
@r-ryantm
-----

Note for maintainers: Please tag this issue in your PR.

Hey y'all, I'm an Engineer over @ Semgrep and we've started using Nix internally, and as part of that, as of 1.69.0 we now have a flake that properly builds everything here https://github.com/semgrep/semgrep/blob/develop/flake.nix.

We're going to make an effort to try and maintain it, but I can't promise anything long term, since we're experimenting with using Nix internally to see if it makes sense for us. I figured this would make y'alls job a bit easier, but if it doesn't then feel free to disregard. If y'all want to contribute to the Semgrep repo to update this flake then feel free to @ me and I will try and get to it within a week or so. The only thing missing from this flake is the tests for the python version of semgrep, and any sort of check tests for semgrep-core/osemgrep, I disabled them since I was struggling to get them working, but will revisit in the future.

 Also a big thanks to you guys since the original semgrep nix file was super helpful! I'm relatively new to Nix so if you see issues with the flake, even if they're small, feel free to lmk either through an issue on the Semgrep repo or over here.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306112
