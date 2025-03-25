From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Tue, 25 Mar 2025 21:40:43 +0000
Message-ID: <388067.rc2012979750@nixpkgs.nixlore.dev>
In-Reply-To: <388067.r2715272805@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev> <388067.r2715272805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#discussion_r2012979750
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/paths.diff b/pkgs/servers/nextcloud/packages/apps/paths.diff

This is a nice way of doing it, I did not know this could be done this elegantly.

Should we put this file and the memories nix in a separate folder?
