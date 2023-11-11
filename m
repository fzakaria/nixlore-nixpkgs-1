From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: workspace doesn't persist between reboots/service restarts
Date: Sat, 11 Nov 2023 16:34:02 +0000
Message-ID: <263623.c1806859917@nixpkgs.nixlore.dev>
In-Reply-To: <263623@nixpkgs.nixlore.dev>
References: <263623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263623#issuecomment-1806859917
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is related to the fact that the runner workspace is allocated under `/run` which also has issues with workspace/free space, since it's usually a tmpfs.
