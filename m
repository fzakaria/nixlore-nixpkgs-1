From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nim-2-0
Date: Fri, 25 Oct 2024 06:21:55 +0000
Message-ID: <350913.c2436971408@nixpkgs.nixlore.dev>
In-Reply-To: <350913@nixpkgs.nixlore.dev>
References: <350913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350913#issuecomment-2436971408
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Project description**
> 
> We currently package Nim 2.2.0 since [this](https://github.com/NixOS/nixpkgs/pull/346578) PR. However, there are some glaring problems with Nim 2.2.x for now:
> 
>     * A lot of packages are outright broken due to changes to the type system (eg. [sigui](https://github.com/levovix0/sigui))
> 
>     * A lot of packages that do end up compiling have issues, like [nimlsp](https://github.com/PMunch/nimlsp/issues/180) completely maxing out the CPU.
> 
> 
> I think we should package Nim 2.0 as a separate package for some time as the Nim team irons out these problems, similar to how there are multiple versions of NodeJS in nixpkgs currently.
> 
> **Metadata**
> 
>     * homepage URL: https://nim-lang.org
> 
>     * source URL: https://github.com/nim-lang/Nim
> 
>     * license: BSD
> 
>     * platforms: Linux and Darwin
> 
> 
> @ehmry @Eveeifyeve
> 
> Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

Yeah I agree with this and I will look into making a pr that will fix this by separating nim 1 & nim 2.
