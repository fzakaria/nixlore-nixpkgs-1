From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Thu, 19 Oct 2023 16:36:59 +0000
Message-ID: <261378.rc1365834523@nixpkgs.nixlore.dev>
In-Reply-To: <261378.r1688197143@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.r1688197143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1365834523
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-epp/default.nix b/pkgs/tools/system/auto-epp/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, python3 }:

Would you be willing to move your package to the new `by-name` set by the way? AFAIK it's not obligatory just yet, but many new packages are shifting towards using this.
