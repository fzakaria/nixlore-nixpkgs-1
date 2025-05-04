From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Sun, 04 May 2025 09:10:19 +0000
Message-ID: <384838.rc2072563448@nixpkgs.nixlore.dev>
In-Reply-To: <384838.rc1968355416@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.rc1968355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r2072563448
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/patches/tests-no-chown.patch b/pkgs/by-name/de/deno/patches/tests-no-chown.patch
> @@ -0,0 +1,77 @@
> +Disable chown, uid and gid tests on Linux. These fail in the Nix sandbox.

Are they are passing with the sandbox on on darwin? nix recently got improved support for larger (in terms of amount of store paths involved) sandboxed builds on darwin.
