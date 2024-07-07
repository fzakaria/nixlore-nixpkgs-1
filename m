From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers-list: create a field `inactivityReason`
Date: Sun, 07 Jul 2024 18:56:40 +0000
Message-ID: <310759.rc1667746258@nixpkgs.nixlore.dev>
In-Reply-To: <310759.patch.aad34d1ad86d@nixpkgs.nixlore.dev>
References: <310759@nixpkgs.nixlore.dev> <310759.patch.aad34d1ad86d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310759#discussion_r1667746258
X-GitHub-Login: rhendric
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

```suggestion
     # - Personal issues
```
