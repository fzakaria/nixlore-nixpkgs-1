From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add NewDawn0
Date: Sun, 29 Oct 2023 18:47:30 +0000
Message-ID: <264174.c1784194933@nixpkgs.nixlore.dev>
In-Reply-To: <264174@nixpkgs.nixlore.dev>
References: <264174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264174#issuecomment-1784194933
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @NewDawn0.

Traditionally, we've been trying to avoid adding new maintainers to the maintainer list before they are marked as maintainers of a package or a module. This is in order to having lots and lots of package-less maintainers in this list. There are also PRs every now and then that cleans the maintainer-list by removing inactive maintainers and removing package/module-less maintainers from the list.

It's quite common to add yourself as maintainer on the first package you create. [You can probably find lots of examples of that here](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aclosed+label%3A%2212.+first-time+contribution%22+init). Alternatively, if there are some packages that you care strongly for, you could add yourself to the list and then mark yourself as maintainer for those.

Also, there are a few guidelines you should follow. Most of the details are in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), where you for example can find the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions), which would impose some needed changes before this PR could've been merged.
