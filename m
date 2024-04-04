From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Thu, 04 Apr 2024 02:37:57 +0000
Message-ID: <300313.rc1550787973@nixpkgs.nixlore.dev>
In-Reply-To: <300313.r1978536342@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev> <300313.r1978536342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#discussion_r1550787973
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/serapi/default.nix b/pkgs/development/coq-modules/serapi/default.nix
> @@ -71,6 +71,7 @@ in
>            if version == "8.11.0+0.11.1" then version

this file can be removed from the chageset
