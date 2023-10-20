From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Fri, 20 Oct 2023 07:48:25 +0000
Message-ID: <261378.rc1366603351@nixpkgs.nixlore.dev>
In-Reply-To: <261378.rc1365834523@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.rc1365834523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1366603351
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-epp/default.nix b/pkgs/tools/system/auto-epp/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, python3 }:

Sure! There's https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
