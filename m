From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 14:59:57 +0000
Message-ID: <421125.c3390632977@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3390632977
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Also a general question: shouldn't PURL be copied from src by default in the generic mkDerivation?
> > 
> > 
> > there is mkDerivation.src and mkDerivation.srcs, For the sake of performance I would like to specify/pass it through only, where i know that it will have an effect and where it is required. Do you see it reasonable to have this for simple derivations like runCommand? I don't
> 
> Derivations without `src`/`srcs` would just not get any PURL set. I just thought we could get GitHub PURLs "for free" for many packages outside Go/Python/Ruby that fetch sources from GitHub.

@YorikSar ok, i gave it one more try through mkderivation directly. If you think this is a better approach, lets do it
