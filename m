From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: mark packages using librusty_v8 as binaryNativeCode
Date: Tue, 11 Jun 2024 12:39:00 +0000
Message-ID: <308949.rc1634811698@nixpkgs.nixlore.dev>
In-Reply-To: <308949.rc1626830750@nixpkgs.nixlore.dev>
References: <308949@nixpkgs.nixlore.dev> <308949.rc1626830750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308949#discussion_r1634811698
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/edge-runtime/librusty_v8.nix b/pkgs/development/web/edge-runtime/librusty_v8.nix
> @@ -1,12 +1,14 @@
> -# auto-generated file -- DO NOT EDIT!

Please see the commit message for why this is removed. If it is *actually* auto-generated, happy to keep it.
