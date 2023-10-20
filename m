From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Fri, 20 Oct 2023 07:52:33 +0000
Message-ID: <261378.rc1366607685@nixpkgs.nixlore.dev>
In-Reply-To: <261378.rc1361037189@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.rc1361037189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1366607685
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-epp/default.nix b/pkgs/tools/system/auto-epp/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, pkgs, lib , fetchFromGitHub }:

While you already changed this, I thought I'd just clarify that I learnt the other day that this is no longer the case. I was looking at the stable manual, but the unstable manual (and now part of the CONTRIBUTING.md docs), this recommendation has been explicitly removed
