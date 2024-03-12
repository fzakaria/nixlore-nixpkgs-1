From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.trivial: use explicit attrsets instead of an implicitly recursive attrset
Date: Tue, 12 Mar 2024 18:22:50 +0000
Message-ID: <295383.rc1521943442@nixpkgs.nixlore.dev>
In-Reply-To: <295383.patch.25d5e313ee99@nixpkgs.nixlore.dev>
References: <295383@nixpkgs.nixlore.dev> <295383.patch.25d5e313ee99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295383#discussion_r1521943442
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -1,18 +1,36 @@
>  { lib }:
>  
>  let
> -  inherit (lib.trivial)

Here's the implicit recursion.
