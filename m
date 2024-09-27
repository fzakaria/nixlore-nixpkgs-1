From: "joshheinrichs-shopify" <joshheinrichs-shopify@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson: 1.3.3 -> 1.5.2
Date: Fri, 27 Sep 2024 22:15:21 +0000
Message-ID: <341139.rc1779256259@nixpkgs.nixlore.dev>
In-Reply-To: <341139.rc1776181363@nixpkgs.nixlore.dev>
References: <341139@nixpkgs.nixlore.dev> <341139.rc1776181363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341139#discussion_r1779256259
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ejson/default.nix b/pkgs/development/tools/ejson/default.nix
> @@ -1,39 +1,20 @@
>  { lib, bundlerEnv, ruby, buildGoModule, fetchFromGitHub }:

oops good catch. fixed and formatted!
