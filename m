From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: format with nixfmt
Date: Thu, 23 May 2024 11:59:49 +0000
Message-ID: <313628.c2126933075@nixpkgs.nixlore.dev>
In-Reply-To: <313628@nixpkgs.nixlore.dev>
References: <313628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313628#issuecomment-2126933075
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The strategy to rebase conflicting changes is:

- run `nixfmt-rfc-style` on your changes
- git commit --amend
- git rebase origin/master

Running the reformat first will reduce the chance for conflicts significantly.
