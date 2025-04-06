From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs28-macport: remove
Date: Sun, 06 Apr 2025 20:31:07 +0000
Message-ID: <396629.rc2030262022@nixpkgs.nixlore.dev>
In-Reply-To: <396629.r2745262732@nixpkgs.nixlore.dev>
References: <396629@nixpkgs.nixlore.dev> <396629.r2745262732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396629#discussion_r2030262022
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -316,6 +316,19 @@
> [...]
> +- `matomo` now defaults to version 5 (previously available as `matomo_5`). Version 4 has been removed as it reached EOL on December 19, 2024.
> +
> +- `matomo-beta` has been removed as the version of the `matomo` package can now be easily overridden through `overrideAttrs` (see [PR #374022](https://github.com/NixOS/nixpkgs/pull/374022))
> +
> +- `docker_24` has been removed, as it was EOL with vulnerabilities since June 08, 2024.
> +
> +- Emacs 28 and 29 have been removed.
> +- Emacs 28 Macport has been removed, while patches for CVE-2024-53920 and CVE-2025-1244 have been backported to Emacs 29 Macport.

```suggestion
- Emacs 28 Macport has been removed, while CVEs of Emacs 29 Macport are patched.
```

Seems more clear.  Feel free to ignore this suggestion.
