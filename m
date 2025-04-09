From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] landrun: init at 0.1.15
Date: Wed, 09 Apr 2025 07:58:43 +0000
Message-ID: <392730.rc2034727822@nixpkgs.nixlore.dev>
In-Reply-To: <392730.patch.23be8883f4bc@nixpkgs.nixlore.dev>
References: <392730@nixpkgs.nixlore.dev> <392730.patch.23be8883f4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392730#discussion_r2034727822
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/landrun/package.nix b/pkgs/by-name/la/landrun/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      and network access controls, without root/containers/SELinux/AppArmor.
> +
> +      It's lightweight, auditable, and wraps Landlock v5 features.
> +
> +      Linux 5.13+ is required for file access restrictions, Linux 6.7+ for TCP restrictions.
> +    '';
> +    homepage = "https://github.com/Zouuup/landrun";
> +    changelog = "https://github.com/Zouuup/landrun/releases/tag/{src.tag}";

```suggestion
    changelog = "https://github.com/Zouuup/landrun/releases/tag/{finalAttrs.src.tag}";
```
