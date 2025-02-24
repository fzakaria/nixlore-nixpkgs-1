From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Mon, 24 Feb 2025 20:13:07 +0000
Message-ID: <384838.rc1968355416@nixpkgs.nixlore.dev>
In-Reply-To: <384838.r2638330735@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.r2638330735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1968355416
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/patches/tests-no-chown.patch b/pkgs/by-name/de/deno/patches/tests-no-chown.patch
> @@ -0,0 +1,77 @@
> +Disable chown, uid and gid tests on Linux. These fail in the Nix sandbox.

Is it worth skipping these tests completely?
I cant remember the status of darwin sandboxing but it might just be worth keeping the platforms standard and skipping these
