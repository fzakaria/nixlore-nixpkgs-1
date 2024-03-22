From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.glib: don't depend on elfutils
Date: Fri, 22 Mar 2024 22:06:21 +0000
Message-ID: <298177.c2016001401@nixpkgs.nixlore.dev>
In-Reply-To: <298177@nixpkgs.nixlore.dev>
References: <298177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298177#issuecomment-2016001401
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The comment in [`elfutils/default.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/misc/elfutils/default.nix) links to https://lists.fedorahosted.org/pipermail/elfutils-devel/2014-November/004223.html.

Ah, dynamically loaded backends. That makes some sense.
