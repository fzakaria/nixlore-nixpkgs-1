From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: split into hooks and into importDubLock
Date: Fri, 29 Aug 2025 03:58:46 +0000
Message-ID: <344744.rc2309069330@nixpkgs.nixlore.dev>
In-Reply-To: <344744.patch.2d62506a97b2@nixpkgs.nixlore.dev>
References: <344744@nixpkgs.nixlore.dev> <344744.patch.2d62506a97b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344744#discussion_r2309069330
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/builddubpackage/hooks/default.nix b/pkgs/build-support/dlang/builddubpackage/hooks/default.nix

I'd just inline this file into its caller
