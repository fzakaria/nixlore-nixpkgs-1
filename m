From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greetd: 0.9.0 -> 0.10.0
Date: Fri, 17 May 2024 17:15:23 +0000
Message-ID: <312468.c2118039609@nixpkgs.nixlore.dev>
In-Reply-To: <312468@nixpkgs.nixlore.dev>
References: <312468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312468#issuecomment-2118039609
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not seeing any options to squash the commits on GitHub. I will submit a new Pull Request with a single commit.

`git rebase -i HEAD~2` on your branch, then force push to crftbt:patch-3
