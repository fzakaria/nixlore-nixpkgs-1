From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.streetsidesoftware.code-spell-checker-german: 2.3.2 -> 2.3.3
Date: Fri, 18 Apr 2025 20:08:50 +0000
Message-ID: <399459.c2816119947@nixpkgs.nixlore.dev>
In-Reply-To: <399459@nixpkgs.nixlore.dev>
References: <399459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399459#issuecomment-2816119947
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you mind pointing me to the resources to understand the process better and what I need to do next time?

Just approve the PR and wait for a committer to merge, like this time.

> What does it mean to have a package under `pkgs/by-name` or better, why would I only have the rights for this directory?

So traditionally only committers have write access to the repo, and PRs are bottlenecked on a small number of committers. Later on we have the https://github.com/NixOS/nixpkgs-merge-bot, enabling maintainers to merge PRs modifying their packages on their own. Since the bot/mechanism is still being test out, it's restricted to r-ryantm (the update bot) opened PRs for package under the `pkgs/by-name` hierarchy.
