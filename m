From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2023.12.1+402 -> 2024.04.1+738
Date: Wed, 08 May 2024 21:58:20 +0000
Message-ID: <310127.rc1594747729@nixpkgs.nixlore.dev>
In-Reply-To: <310127.rc1594741173@nixpkgs.nixlore.dev>
References: <310127@nixpkgs.nixlore.dev> <310127.rc1594741173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310127#discussion_r1594747729
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix

Or maybe even adding `RSTUDIO_DISABLE_CHECK_FOR_UPDATES=ON` then we don't have to bother with cmake options?
