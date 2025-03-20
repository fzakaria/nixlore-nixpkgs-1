From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix some more `sourceRoot`s
Date: Thu, 20 Mar 2025 12:07:11 +0000
Message-ID: <391287.c2740232908@nixpkgs.nixlore.dev>
In-Reply-To: <391287@nixpkgs.nixlore.dev>
References: <391287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391287#issuecomment-2740232908
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It substitutes the same `"source"` string in both cases by default, so it's a noop by default.

It is not a noop where I removed `./` from the beginning of `sourceRoot`, but I only did that for leaf packages.
