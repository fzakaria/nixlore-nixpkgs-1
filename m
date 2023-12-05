From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Tue, 05 Dec 2023 15:23:46 +0000
Message-ID: <272083.rc1415803972@nixpkgs.nixlore.dev>
In-Reply-To: <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1415803972
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,64 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +    At the time this is only not necessary for sub-libraries tested with [`tests/misc.nix`](./tests/misc.nix).
> +
> +  See [running tests](#running-tests) for more details on the test suites.
> +
> +- **Write clean code**
> +
> +  Name variables well, even if they're internal.
> +  Add code comments where the code isn't self-explanatory.

We still might want to suggest that self-explanatory code is good, as suggested earlier.
