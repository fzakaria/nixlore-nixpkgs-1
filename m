From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config.rocmSupport: init option
Date: Tue, 14 Nov 2023 13:48:37 +0000
Message-ID: <267334.c1810237365@nixpkgs.nixlore.dev>
In-Reply-To: <267334@nixpkgs.nixlore.dev>
References: <267334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267334#issuecomment-1810237365
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm all for this, but I tried to add this in #261578 and we may want to look at the potential pitfalls mentioned there. [`01bcd69` (commits)](https://github.com/NixOS/nixpkgs/commits/01bcd69ed8cb13f38c5fc7cd23a7250b5c594e49) cc @lovesegfault
> 
> Making cuda and rocm mutually exclusive is not something I want to get into.

It's just kind of an iffy situation, because the majority of projects I've seen that use cuda or rocm tend to not compile them both.
It can either be done on the derivation level or the config level. I'm not sure if there's a point to letting there be both when typically you don't have an AMD and NVIDIA GPU on the same system.
