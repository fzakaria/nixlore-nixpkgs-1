From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Tue, 25 Feb 2025 15:56:23 +0000
Message-ID: <384838.rc1970072384@nixpkgs.nixlore.dev>
In-Reply-To: <384838.rc1968357579@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.rc1968357579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1970072384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/patches/unvendor-sqlite.patch b/pkgs/by-name/de/deno/patches/unvendor-sqlite.patch
> @@ -0,0 +1,13 @@
> +diff --git a/Cargo.toml b/Cargo.toml

We could easily replace this patch with substituteInPlace
