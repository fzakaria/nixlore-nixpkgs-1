From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freebsd: Fix obscure c++98 interaction used by gbenchmark
Date: Thu, 19 Sep 2024 06:00:02 +0000
Message-ID: <335454.rc1766205084@nixpkgs.nixlore.dev>
In-Reply-To: <335454.patch.9e9a1f737d02@nixpkgs.nixlore.dev>
References: <335454@nixpkgs.nixlore.dev> <335454.patch.9e9a1f737d02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335454#discussion_r1766205084
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch
> @@ -0,0 +1,41 @@
> +From 22cdafe197ac960c5ce839ef6ec699b59f4b0080 Mon Sep 17 00:00:00 2001

Where is this patch used?
