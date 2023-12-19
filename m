From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Tue, 19 Dec 2023 21:29:00 +0000
Message-ID: <272083.rc1431955901@nixpkgs.nixlore.dev>
In-Reply-To: <272083.rc1422188965@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.rc1422188965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1431955901
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,70 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +### Name the interface appropriately
> +
> +When introducing new names to the interface, such as new function, or new function attributes,
> +make sure to name it appropriately.
> +
> +Names should be self-explanatory and consistent with the rest of `lib`.
> +If there's no obvious best name, include the alternatives you considered.
> +If you don't know what name to choose, indicate this as a discussion point in the PR.

Alright I'll just remove this sentence again. Let's merge before this stalls out for too long. Feel free to open follow-up PRs if there's something to improve.
