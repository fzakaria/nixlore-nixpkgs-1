From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 08:56:22 +0000
Message-ID: <311836.r2057320951@nixpkgs.nixlore.dev>
In-Reply-To: <311836@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#pullrequestreview-2057320951
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

First, thank you so much for splitting this into small, easily reviewable commits.

How come we're using NetBSD make and working around its differences instead of just building OpenBSD make?
