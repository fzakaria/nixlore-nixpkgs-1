From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Sat, 08 Feb 2025 15:23:54 +0000
Message-ID: <380005.rc1947843518@nixpkgs.nixlore.dev>
In-Reply-To: <380005.patch.d4b968ff0be4@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.patch.d4b968ff0be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1947843518
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
> @@ -102,17 +102,22 @@ lib.runTests (
> [...]
> +    "canExecute"
> +    "emulator"
> +    "emulatorAvailable"
> +    "equals"
> +    "isCompatible"
> +    "notEquals"
> +    "staticEmulatorAvailable"
> +  ])

This PR was adding a `removeAttrs` here anyway, so I've added an extra commit that refactors this test to take advantage of it.

This is a little out of scope, so I can drop the commit if preferred.
