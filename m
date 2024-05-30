From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] supergfxctl-plasmoid: init at 2.0.0
Date: Thu, 30 May 2024 20:24:53 +0000
Message-ID: <315196.rc1621389740@nixpkgs.nixlore.dev>
In-Reply-To: <315196.patch.71ecb99a5a44@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev> <315196.patch.71ecb99a5a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196#discussion_r1621389740
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
> @@ -0,0 +1,55 @@
> +{ lib
> +, stdenv
> +, fetchFromGitLab
> +, cmake

This one might also be already included (can't try it out right now)
