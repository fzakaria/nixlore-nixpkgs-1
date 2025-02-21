From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Fri, 21 Feb 2025 12:44:11 +0000
Message-ID: <371541.c2674460462@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#issuecomment-2674460462
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removed `pytestCheckHook` from beancount v3 package because using
> 
> ```
> preCheck = ''
>   # import from $out
>   rm -r beancount
> ''  
> ```
> 
> left no tests to run and caused pytest to fail.

Then do something different like renaming the directory or copy the tests before removing it.
