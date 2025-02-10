From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vwifi: init at 6.3-unstable-2025-02-04
Date: Mon, 10 Feb 2025 07:46:44 +0000
Message-ID: <375260.rc1948534353@nixpkgs.nixlore.dev>
In-Reply-To: <375260.patch.3c86adfe01cc@nixpkgs.nixlore.dev>
References: <375260@nixpkgs.nixlore.dev> <375260.patch.3c86adfe01cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375260#discussion_r1948534353
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vw/vwifi/makefile.patch b/pkgs/by-name/vw/vwifi/makefile.patch
> @@ -0,0 +1,39 @@
> [...]
> + THREAD_LIBS := -lpthread
> + 
> +@@ -101,7 +101,7 @@ gitversion: .git
> + 	@sed -i "s/^\(VERSION.[^\-]*\)\(-.*\)\?/\1-$(shell git log --pretty=format:"%h" -n 1)/g" Makefile
> + 
> + install : build
> +-ifneq ($(EUID),0)
> ++ifneq (1,1)

If this is going to be upstreamed we should just delete this branch and the EUID variable.
