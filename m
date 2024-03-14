From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.trivial: use explicit attrsets instead of an implicitly recursive attrset
Date: Thu, 14 Mar 2024 19:36:55 +0000
Message-ID: <295383.rc1525401064@nixpkgs.nixlore.dev>
In-Reply-To: <295383.rc1521943442@nixpkgs.nixlore.dev>
References: <295383@nixpkgs.nixlore.dev> <295383.rc1521943442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295383#discussion_r1525401064
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -1,18 +1,36 @@
>  { lib }:
>  
>  let
> -  inherit (lib.trivial)

Agreeing with Robert here!
