From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clifm: 1.17 -> 1.18
Date: Mon, 25 Mar 2024 00:33:14 +0000
Message-ID: <298618.rc1536950674@nixpkgs.nixlore.dev>
In-Reply-To: <298618.patch.2e8054564245@nixpkgs.nixlore.dev>
References: <298618@nixpkgs.nixlore.dev> <298618.patch.2e8054564245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298618#discussion_r1536950674
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/clifm/default.nix b/pkgs/applications/file-managers/clifm/default.nix
> @@ -1,22 +1,36 @@
> -{ stdenv, lib, fetchFromGitHub, libcap, acl, file, readline, python3 }:
> +{
> +  stdenv,

Is that atrocity the end result of RFC? Look how they massacred the set.
My apologies...
