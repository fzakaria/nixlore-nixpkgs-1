From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livi: init at 0.0.6
Date: Sat, 13 Apr 2024 16:14:18 +0000
Message-ID: <295711.c2053690927@nixpkgs.nixlore.dev>
In-Reply-To: <295711@nixpkgs.nixlore.dev>
References: <295711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295711#issuecomment-2053690927
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Oh you forgot to add `wrapGAppsHook4` to `nativeBuildInputs`. Gstreamer packages add `$GST_PLUGIN_SYSTEM_PATH_1_0` but don't create a wrapper themselves. `wrapGAppsHook4` can handle it for you. If you use other wrappers, you have to manually append it.
> 
Thanks. adding `wrapGAppsHook4` fixed the issue. 

> That's not the case. Just others will ping you for issues and build failures, and you can deal with automatic updates yourself.

I added myself to the maintainers.


Also, I squashed the commits and fixed the messages. I think it should fit the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) now.
