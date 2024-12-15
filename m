From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] [24.11] Backport gnome updates/fixes
Date: Sun, 15 Dec 2024 20:12:24 +0000
Message-ID: <365374.c2544038314@nixpkgs.nixlore.dev>
In-Reply-To: <365374@nixpkgs.nixlore.dev>
References: <365374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365374#issuecomment-2544038314
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 packages failed to build:
> 
>     * quickgui 
>     * quickgui.debug
>     * quickgui.pubcache

They also fail on the base branch (release-24.11). So there should be no build regressions, at least.
