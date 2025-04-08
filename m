From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Tue, 08 Apr 2025 15:50:48 +0000
Message-ID: <385960.rc2033511086@nixpkgs.nixlore.dev>
In-Reply-To: <385960.r2750516595@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.r2750516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2033511086
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/arrayDifference/arrayDifference.bash b/pkgs/build-support/setup-hooks/arrayUtilities/arrayDifference/arrayDifference.bash
> @@ -0,0 +1,63 @@
> +# shellcheck shell=bash
> +
> +# arrayDifference
> +# Computes the difference of two arrays.

Should perhaps clarify that, using Python doc to illustrate, this is ~[`set.difference`](https://docs.python.org/3/library/stdtypes.html#frozenset.difference) and not [`set.symmetric_difference`](https://docs.python.org/3/library/stdtypes.html#frozenset.symmetric_difference).
