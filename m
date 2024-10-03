From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update default.nix
Date: Thu, 03 Oct 2024 00:29:47 +0000
Message-ID: <345624.c2390268645@nixpkgs.nixlore.dev>
In-Reply-To: <345624@nixpkgs.nixlore.dev>
References: <345624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345624#issuecomment-2390268645
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests; you should be targeting the master branch, not nixos-24.05. (After a PR is merged to master, you can try backporting it to **release**-24.05.)

(Go ahead and make another PR; I'm closing this one only because changing the base of PRs in the GitHub interface often leads to hundreds of people being notified.)
