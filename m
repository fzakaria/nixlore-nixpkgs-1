From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: add overriding methods
Date: Thu, 03 Jul 2025 08:58:52 +0000
Message-ID: <421480.rc2182248486@nixpkgs.nixlore.dev>
In-Reply-To: <421480.patch.f2b3aeb38376@nixpkgs.nixlore.dev>
References: <421480@nixpkgs.nixlore.dev> <421480.patch.f2b3aeb38376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421480#discussion_r2182248486
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -1,4 +1,13 @@
> [...]
> +    "index.html#sec-override-nixos-test"
> +  ],
> +  "test-opt-rawTestDerivationArg": [
> +    "index.html#test-opt-rawTestDerivationArg"
> +  ],
> +  "ex-nixos-test-extendNixOS": [
> +    "index.html#ex-nixos-test-extendNixOS"
> +  ],

Those redirects are currently in a separate commit. They should be squashed into the commits they are introduced in, to make those commits atomic.
