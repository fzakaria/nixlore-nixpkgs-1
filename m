From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move xorg packages to own files
Date: Fri, 27 Oct 2023 02:47:26 +0000
Message-ID: <262669.rc1374015454@nixpkgs.nixlore.dev>
In-Reply-To: <262669.rc1368190375@nixpkgs.nixlore.dev>
References: <262669@nixpkgs.nixlore.dev> <262669.rc1368190375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262669#discussion_r1374015454
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/call-xorg.nix b/pkgs/servers/x11/xorg/call-xorg.nix

The generation script does [unnecessary work](https://github.com/NixOS/nixpkgs/issues/207978#issuecomment-1782199815) during updates though.

However, I think the important point is to have a updater script to enable automatic package updates.
