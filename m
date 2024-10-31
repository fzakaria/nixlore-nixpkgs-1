From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Thu, 31 Oct 2024 05:27:46 +0000
Message-ID: <352419.c2449035176@nixpkgs.nixlore.dev>
In-Reply-To: <352419@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#issuecomment-2449035176
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect there are extremely few users of the Qt Wayland Compositor API in‐tree, maybe even zero. But `nixpkgs-review` and `git log` can answer these questions.

At least `deepin.dde-shell` uses the Qt Wayland Compositor API，which uses the wayland protocol to load plugins, allowing plugins to run in separate processes

But there is probably no other users，qtwayland compositor once had [a serious bug](https://github.com/NixOS/nixpkgs/pull/337913), but it did not receive any user feedback
