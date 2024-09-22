From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sun, 22 Sep 2024 01:44:29 +0000
Message-ID: <343376.c2365409220@nixpkgs.nixlore.dev>
In-Reply-To: <343376@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#issuecomment-2365409220
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you need easy access to `optional-dependencies`, just add something like `withXXX` as an argument like others.
> 
> I suggest doing something similar to how poetry is packaged.

I implemented that: https://github.com/NixOS/nixpkgs/pull/343632
