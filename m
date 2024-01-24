From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] nextcloud-notify_push 0.6.6 -> 0.6.7, update apps
Date: Wed, 24 Jan 2024 19:41:22 +0000
Message-ID: <283490.c1908800161@nixpkgs.nixlore.dev>
In-Reply-To: <283490@nixpkgs.nixlore.dev>
References: <283490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283490#issuecomment-1908800161
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed one more commit trying to fix failures like: https://github.com/NixOS/nixpkgs/pull/281647/checks?check_run_id=20605748932

An alternative would be to just disable builds for darwin, I'd let the maintainers decide on that.
