From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Sun, 04 May 2025 13:01:16 +0000
Message-ID: <384838.rc2072612903@nixpkgs.nixlore.dev>
In-Reply-To: <384838.rc1968355416@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.rc1968355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r2072612903
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/patches/tests-no-chown.patch b/pkgs/by-name/de/deno/patches/tests-no-chown.patch
> @@ -0,0 +1,77 @@
> +Disable chown, uid and gid tests on Linux. These fail in the Nix sandbox.

Yes, these tests did pass on Darwin with `sandbox = relaxed`.
