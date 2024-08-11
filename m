From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: 2.7.4 -> 2.8.0
Date: Sun, 11 Aug 2024 18:05:40 +0000
Message-ID: <325590.c2282841668@nixpkgs.nixlore.dev>
In-Reply-To: <325590@nixpkgs.nixlore.dev>
References: <325590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325590#issuecomment-2282841668
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~Update: the login feature doesn't work on my build. I tried to update wxwidgets to see if that was the issue, but it doesn't seem to want to compile afterward.~
> 
> Nevermind, this appears to be an upstream issue. We will probably be waiting a while for that to be fixed, so we should be fine to merge.

Could this be related to [this](https://github.com/prusa3d/PrusaSlicer/releases/tag/version_2.8.0)?

>### IMPORTANT note for Linux users
>
>PrusaSlicer now depends on WebKit library, which greatly complicates its distribution. Latest Linux distributions (such as Ubuntu 24.04, Fedora 40) ship with newer version of WebKit than older (but still supported) distros. Bundling WebKit into the AppImage is difficult because it leads to various issues with its dependencies. So far we did not manage to create an AppImage that would reliably run on all relevant distros.

I don't see webkit being added as a dependency anywhere in here.
