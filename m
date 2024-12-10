From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: 1.14.4 -> 1.14.5
Date: Tue, 10 Dec 2024 03:08:23 +0000
Message-ID: <363461.r2490791969@nixpkgs.nixlore.dev>
In-Reply-To: <363461@nixpkgs.nixlore.dev>
References: <363461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363461#pullrequestreview-2490791969
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [previous bump](https://github.com/NixOS/nixpkgs/pull/347667) was based on `master`. Is there a reason for the change to `staging`? It'd be nice to have the security fix fast tracked, and <= 100 rebuilds isn't *that* many (assuming that isn't 100 very large packages lol)
