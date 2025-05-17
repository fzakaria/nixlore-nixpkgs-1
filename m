From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrencode: fix build failure
Date: Sat, 17 May 2025 16:30:30 +0000
Message-ID: <407835.r2848346018@nixpkgs.nixlore.dev>
In-Reply-To: <407835@nixpkgs.nixlore.dev>
References: <407835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407835#pullrequestreview-2848346018
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would suggest that you arrage your commits like this:

1. `qrencode: update src to GitHub`, in which you use fetchFromGitHub and add autoreconfHook; and
2. `qrencode: remove SDL2 from nativeCheckInputs`
