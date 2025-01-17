From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Fri, 17 Jan 2025 13:03:14 +0000
Message-ID: <371082.c2598322390@nixpkgs.nixlore.dev>
In-Reply-To: <371082@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#issuecomment-2598322390
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there @philiptaron -- since you were kind enough to look at my other PR, and I've had trouble getting reviewers for `mkBinaryCache`, is there any way I could trouble you to look at this one as well? It should be a perf improvement only with no change to functionality.

This is the 2nd of 3 PRs I'd like to make to get `mkBinaryCache` to be fast and well-tested.
