From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-check-by-name: make all github-driven checks locally reproducible
Date: Sun, 12 Nov 2023 03:58:33 +0000
Message-ID: <266937.c1806993715@nixpkgs.nixlore.dev>
In-Reply-To: <266937@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937#issuecomment-1806993715
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commands in the action aren't actually reproducible since they depend on the base branch and the channel.

These are passed in environment variables, which are printed.



> the action should also just use this command then.

That is the most important part.  I'm on board as long as that is true.
