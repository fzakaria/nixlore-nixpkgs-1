From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: ignore beta versions in updateScript
Date: Mon, 16 Dec 2024 13:34:24 +0000
Message-ID: <365538.c2545648623@nixpkgs.nixlore.dev>
In-Reply-To: <365538@nixpkgs.nixlore.dev>
References: <365538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365538#issuecomment-2545648623
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the point of `.*` at the end? If anything, I would add something at the beginning (to have `(-BETA[.])` or `[-]BETA[.]`) because the expressions is passed to grep as-is without `--` in front.
