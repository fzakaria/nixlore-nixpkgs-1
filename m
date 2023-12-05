From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Tue, 05 Dec 2023 19:00:14 +0000
Message-ID: <272083.rc1416153572@nixpkgs.nixlore.dev>
In-Reply-To: <272083.rc1415807415@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.rc1415807415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1416153572
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,64 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +
> +  See [running tests](#running-tests) for more details on the test suites.
> +
> +- **Write clean code**
> +
> +  Name variables well, even if they're internal.
> +  Add code comments where the code isn't self-explanatory.
> +

Not a fan of that section, but sure we have it, let's reference it. Most of it should become obsolete with NixOS/rfcs#166 :)
