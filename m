From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo7: 7.1 -> 7.1.1
Date: Mon, 16 Sep 2024 06:12:42 +0000
Message-ID: <340523.c2352085860@nixpkgs.nixlore.dev>
In-Reply-To: <340523@nixpkgs.nixlore.dev>
References: <340523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340523#issuecomment-2352085860
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 340523 --checkout commit` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 
>     * texinfo7

Could be due flaky tests in `kyua`? I have the build fail sometimes because of it: https://github.com/NixOS/nixpkgs/pull/341307#issuecomment-2345442792
