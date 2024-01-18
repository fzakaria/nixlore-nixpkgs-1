From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add asaph
Date: Thu, 18 Jan 2024 08:56:01 +0000
Message-ID: <281623.c1898053671@nixpkgs.nixlore.dev>
In-Reply-To: <281623@nixpkgs.nixlore.dev>
References: <281623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281623#issuecomment-1898053671
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @asaph96, welcome to nixpkgs!

Usually, we're trying to avoid adding new maintainers to the maintainer list before they are marked as maintainers of a package or a module. This is in order to avoid having lots of package-less maintainers in this list. There are also PRs every now and then that cleans the maintainer-list by removing inactive maintainers and removing package/module-less maintainers from the list.

It's quite common to add yourself as maintainer on the first package you create. [You can probably find lots of examples of that here](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aclosed+label%3A%2212.+first-time+contribution%22+init). Alternatively, if there are some packages that you care strongly for, you could add yourself to the list and then mark yourself as maintainer for those.
