From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torzu: drop
Date: Mon, 12 May 2025 16:47:12 +0000
Message-ID: <406445.c2873276227@nixpkgs.nixlore.dev>
In-Reply-To: <406445@nixpkgs.nixlore.dev>
References: <406445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406445#issuecomment-2873276227
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like we switched to a fork opened by the PR author in #388823 without any review scrutiny. Even [that fork’s readme](https://git.ynh.ovh/liberodark/torzu/src/commit/eaa9c9e3a46eb5099193b11d620ddfe96b6aec83/README.md) says:
> 
> > A lot of fake Torzu websites have popped up. These are not mine. **This project will not have a clearnet website for the foreseeable future!** I highly advice against downloading anything from these websites, specially if their intention is clearly to make money through advertisements.
> 
> Regardless of the Nintendo side of it, I don’t think we can support packages without canonical clearnet upstreams in Nixpkgs, at least in the absence of a `fetchtor` or something. I agree that we probably shouldn’t package at least this specific software.

Hi,

I've clarified this change.
It's also important to put a few things into context: I hadn't heard anything about how we couldn't replace a dead repository.
Over time, I've learned a little more about the nixpgs rules.
Also made this update to help a user in need as my main motivation is to help.

https://github.com/NixOS/nixpkgs/pull/388823#issuecomment-2873059182

Best Regards
