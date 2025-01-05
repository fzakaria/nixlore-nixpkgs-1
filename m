From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {licenses, check-meta}: add support for faircode licenses and specific license acceptance
Date: Sun, 05 Jan 2025 22:42:14 +0000
Message-ID: <370685.rc1903353576@nixpkgs.nixlore.dev>
In-Reply-To: <370685.rc1903346029@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev> <370685.rc1903346029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685#discussion_r1903353576
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -2,25 +2,41 @@
> [...]
> +      # Most of our licenses are Free, explicitly declare unfree additions as such!
> +      free ? true,
> +      deprecated ? false,
> +      spdxId ? null,
> +      url ? null,
> +      fullName ? null,
> +      redistributable ? free,
> +      faircode ? false,

That sounds like a reasonable take to me; consider my feedback above entirely conditional on adding this metadata at all, which you rightly identify as the larger question.
