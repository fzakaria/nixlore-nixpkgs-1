From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: build on Darwin at 3.0.3
Date: Wed, 25 Jun 2025 23:23:13 +0000
Message-ID: <420038.rc2167799132@nixpkgs.nixlore.dev>
In-Reply-To: <420038.rc2167684256@nixpkgs.nixlore.dev>
References: <420038@nixpkgs.nixlore.dev> <420038.rc2167684256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420038#discussion_r2167799132
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libei/package.nix b/pkgs/by-name/li/libei/package.nix

You mean the patch I added to remove the bundle, right?

FWIW, that part builds a .dmg file. I don't think we need that in Nixpkgs. It doesn't work at present, apparently because the macOS bintools in Nixpkgs are not up to the task (calling `strip` fails with some binary error).
