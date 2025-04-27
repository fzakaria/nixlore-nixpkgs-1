From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var, remove treewide duplication"
Date: Sun, 27 Apr 2025 17:08:17 +0000
Message-ID: <389943.c2833552003@nixpkgs.nixlore.dev>
In-Reply-To: <389943@nixpkgs.nixlore.dev>
References: <389943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389943#issuecomment-2833552003
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the same flag is passed multiple times, only the last instance is retained and applied.

This means an application setting the features itself can just ignore that the electron wrapper already did that, as long as the electron wrapper's features flag ends up being passed first.
