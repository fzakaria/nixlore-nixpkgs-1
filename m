From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: fix darwin build and clean up
Date: Wed, 26 Feb 2025 19:21:46 +0000
Message-ID: <384999.rc1972248286@nixpkgs.nixlore.dev>
In-Reply-To: <384999.rc1972171753@nixpkgs.nixlore.dev>
References: <384999@nixpkgs.nixlore.dev> <384999.rc1972171753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384999#discussion_r1972248286
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simulide/clang-fix-protected-field.patch b/pkgs/by-name/si/simulide/clang-fix-protected-field.patch
> @@ -0,0 +1,15 @@
> +diff --git a/src/mcusim/mcuinterface.h b/src/mcusim/mcuinterface.h

Added a comment
