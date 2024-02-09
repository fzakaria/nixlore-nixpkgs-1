From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2023-04-10 -> nightly-2024-02-09
Date: Fri, 09 Feb 2024 00:30:58 +0000
Message-ID: <282460.c1935144045@nixpkgs.nixlore.dev>
In-Reply-To: <282460@nixpkgs.nixlore.dev>
References: <282460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282460#issuecomment-1935144045
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So much for "the weekend." But alas, I did look at it, and indeed, that fix seems to be the way to go, so I applied it and also updated the PR to `nightly-2024-02-09` for good measure, removing another Git dependency from `Cargo.lock`.
