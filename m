From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers-list: create a field `inactivityReason`
Date: Sun, 07 Jul 2024 17:32:30 +0000
Message-ID: <310759.rc1667734997@nixpkgs.nixlore.dev>
In-Reply-To: <310759.rc1667728265@nixpkgs.nixlore.dev>
References: <310759@nixpkgs.nixlore.dev> <310759.rc1667728265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310759#discussion_r1667734997
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14,6 +14,37 @@
> [...]
> +     # The most immediate use of this attribute is to mark maintainers that are
> +     # not contributing to Nixpkgs from a long amount of time.
> +     # Nonetheless it can be used to mark any *long term inactivity*, including
> +     # but not limited to:
> +     #
> +     # - Sabbatical leave
> +     # - Retirement
> +     # - Intimate issues

I guess they meant "Private issues" or whatever fallback when you don't feel like providing reasons?
