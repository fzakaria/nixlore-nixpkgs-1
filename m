From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hyprlandPlugins.hypr-dynamic-cursors
Date: Thu, 19 Dec 2024 13:52:20 +0000
Message-ID: <366182.c2554107598@nixpkgs.nixlore.dev>
In-Reply-To: <366182@nixpkgs.nixlore.dev>
References: <366182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366182#issuecomment-2554107598
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually what happens is that these plugins are only updated in upstream repos after a Hyprland update (they do not follow Hyprland-git for some reason).

It was decided by Hyprland maintainers on Nixpkgs (me, fufexan and others) that Hyprland update will not be held back just because a plugin failed to meet Hyprland release schedule.

If you encounter a build failure due to an outdated plugin, consider making a PR updating the particular plugin (if available). Then tag us, so we can review and merge. Consider also [becoming a maintainer](https://github.com/NixOS/nixpkgs/tree/b3f8f2ce9d64afafd5d207cb0ffd6c4342c2e1e8/maintainers#how-to-become-a-maintainer) of these plugins here on Nixpkgs, as they do not get enough attention.
