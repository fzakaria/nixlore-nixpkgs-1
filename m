From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Tue, 25 Feb 2025 12:12:28 +0000
Message-ID: <384838.rc1969646042@nixpkgs.nixlore.dev>
In-Reply-To: <384838.rc1968355416@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.rc1968355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1969646042
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/patches/tests-no-chown.patch b/pkgs/by-name/de/deno/patches/tests-no-chown.patch
> @@ -0,0 +1,77 @@
> +Disable chown, uid and gid tests on Linux. These fail in the Nix sandbox.

I'm also not fully familiar with the Darwin sandbox, but these tests do pass on Darwin for some reason. We could also completely drop them, I don't have a strong opinion.
