From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frogmouth: add missing `xdg` dependency
Date: Thu, 18 Jan 2024 23:00:16 +0000
Message-ID: <281861.c1899353380@nixpkgs.nixlore.dev>
In-Reply-To: <281861@nixpkgs.nixlore.dev>
References: <281861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281861#issuecomment-1899353380
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex Thanks! And you're right: `pyproject.toml` was the "culprit".
Adding a second, according patch line fixes the build. I've prepared a new PR for this:
https://github.com/NixOS/nixpkgs/pull/281901

Can I trouble you for a re-review? :)
