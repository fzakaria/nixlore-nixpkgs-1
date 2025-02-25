From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Tue, 25 Feb 2025 12:14:21 +0000
Message-ID: <384838.rc1969649065@nixpkgs.nixlore.dev>
In-Reply-To: <384838.rc1968357579@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.rc1968357579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1969649065
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/patches/unvendor-sqlite.patch b/pkgs/by-name/de/deno/patches/unvendor-sqlite.patch
> @@ -0,0 +1,13 @@
> +diff --git a/Cargo.toml b/Cargo.toml

It's used, but you made me realize this is not strictly related to tests, I just think it would be a good idea. Just like how we unvendored `libffi` after it caused a build failure a few months ago: https://github.com/NixOS/nixpkgs/pull/368102

Should I drop this change?
