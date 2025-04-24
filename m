From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.sway.enable` and `programs.niri.enable` conflict
Date: Thu, 24 Apr 2025 14:11:06 +0000
Message-ID: <372034.c2827770495@nixpkgs.nixlore.dev>
In-Reply-To: <372034@nixpkgs.nixlore.dev>
References: <372034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372034#issuecomment-2827770495
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But it should not be necessary for Niri to disable the wlr portal outright
> 
> Correct. It doesn't outright disable it though; it simply _doesn't enable it_. [#400287](https://github.com/NixOS/nixpkgs/issues/400287) was caused by the Hyprland module wanting to do the same thing (i.e. not enabling `xdp-wlr`), but not being considered when implementing a proper fix for the issue that we are discussing under.

I was wondering why it was even necessary to set an option if another option should be enabled or not enabled.
Looks like an unnecessary abstraction or proxy to me
