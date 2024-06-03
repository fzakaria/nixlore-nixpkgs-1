From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Mon, 03 Jun 2024 13:16:28 +0000
Message-ID: <290715.c2145180112@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2145180112
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is green for x86_64-darwin. Meaning, it should be safe to delete those binary files.

It'd be great @linsui if you'd give your :+1: on my commit.

Other then that, I expect CI to be green for all other attributes, and then this should be good to go.

For anyone else who haven't had time yet to re-review this PR, this is your time - until CI is fully green.
