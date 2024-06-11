From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-tray: migrate to buildGoModule
Date: Tue, 11 Jun 2024 19:38:47 +0000
Message-ID: <318563.rc1635391615@nixpkgs.nixlore.dev>
In-Reply-To: <318563@nixpkgs.nixlore.dev>
References: <318563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318563#discussion_r1635391615
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncthing-tray/modules.patch b/pkgs/by-name/sy/syncthing-tray/modules.patch

Can't we open this as an upstream PR and then apply the patch, similar to the other package migrations? This way we don't need to keep the patch in-tree.
