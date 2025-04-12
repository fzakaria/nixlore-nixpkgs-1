From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: 2.3.3 -> 2.4.0, add maintainer
Date: Sat, 12 Apr 2025 08:39:21 +0000
Message-ID: <383092.c2798739312@nixpkgs.nixlore.dev>
In-Reply-To: <383092@nixpkgs.nixlore.dev>
References: <383092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383092#issuecomment-2798739312
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i mean doesn't this also link against both soup2 and soup3, which is not supported?
cant find anything that would be affected by this (the browser seemingly works fine, including video playback)
for reference: https://github.com/NixOS/nixpkgs/pull/265771#pullrequestreview-2610596772
>
> its prooobably fine ...

Probably not. `luakit` is already pulling `libsoup_3` via `gst-plugins-good`. After https://github.com/NixOS/nixpkgs/pull/395063, the libnice will be libsoup_3 too.
