From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Mon, 24 Feb 2025 20:20:17 +0000
Message-ID: <384838.r2638330735@nixpkgs.nixlore.dev>
In-Reply-To: <384838@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#pullrequestreview-2638330735
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be nice to have tests back, good stuff.
They used to be a bit flakey so something to keep an eye on.

Added a few comments/questions

Also, by how much do you think this affects build times? Since the deno build is already very long due to the time spent linking.
