From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xdg-desktop-portal-gtk: Enable all default portals unconditionally
Date: Wed, 09 Oct 2024 19:29:57 +0000
Message-ID: <345979.rc1794122745@nixpkgs.nixlore.dev>
In-Reply-To: <345979.rc1787940064@nixpkgs.nixlore.dev>
References: <345979@nixpkgs.nixlore.dev> <345979.rc1787940064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345979#discussion_r1794122745
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix b/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix

Package option removals are generally breaking, as it's very cumbersome to do anything otherwise, and generally very small numbers of people are affected.  I don't think every option removal needs a comment explaining that it's a breaking change.
