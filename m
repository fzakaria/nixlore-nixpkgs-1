From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] factorio_2 + factorio-space-age: init at 2.0.8
Date: Wed, 30 Oct 2024 13:43:21 +0000
Message-ID: <350379.c2447207297@nixpkgs.nixlore.dev>
In-Reply-To: <350379@nixpkgs.nixlore.dev>
References: <350379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350379#issuecomment-2447207297
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got two GitHub Action failure notifications for this PR:

https://github.com/NixOS/nixpkgs/actions/runs/11594177669
https://github.com/NixOS/nixpkgs/actions/runs/11594177693

Both of them sound like GitHub was still trying to run pull request actions after the PR was closed and I deleted my branch, and that was leading to it failing to check out the changes? I plan to ignore them unless someone thinks otherwise.
