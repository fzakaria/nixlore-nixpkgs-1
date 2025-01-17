From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Fri, 17 Jan 2025 13:39:01 +0000
Message-ID: <371082.c2598389297@nixpkgs.nixlore.dev>
In-Reply-To: <371082@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#issuecomment-2598389297
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi there @philiptaron -- since you were kind enough to look at my other PR, and I've had trouble getting reviewers for `mkBinaryCache`, is there any way I could trouble you to look at this one as well?

On it. I've had a lot of experience with multiprocessing pools so you got the "watch out for dragons" review. 😬
