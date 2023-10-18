From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua386: init at 0.0.19
Date: Wed, 18 Oct 2023 16:06:18 +0000
Message-ID: <261475.rc1364140430@nixpkgs.nixlore.dev>
In-Reply-To: <261475.rc1362905242@nixpkgs.nixlore.dev>
References: <261475@nixpkgs.nixlore.dev> <261475.rc1362905242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261475#discussion_r1364140430
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ui/uiua386/package.nix b/pkgs/by-name/ui/uiua386/package.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenvNoCC, fetchFromGitHub }:

yeah, I just had to rebase the latest master.
