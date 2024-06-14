From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanopb: Fix self-inclusive src
Date: Fri, 14 Jun 2024 20:34:25 +0000
Message-ID: <315684.rc1640331118@nixpkgs.nixlore.dev>
In-Reply-To: <315684.patch.892f87e2147b@nixpkgs.nixlore.dev>
References: <315684@nixpkgs.nixlore.dev> <315684.patch.892f87e2147b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315684#discussion_r1640331118
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanopb/test-message-with-options/default.nix b/pkgs/development/libraries/nanopb/test-message-with-options/default.nix
> @@ -1,9 +1,15 @@
> -{ stdenv, protobuf, nanopb }:
> +{ stdenv, protobuf, nanopb, lib }:

here and elsewhere: lib usually goes at the start of these argument lists, but it doesn't matter.
