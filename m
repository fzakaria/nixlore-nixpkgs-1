From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 6.4.breeze6.4.0
Date: Sat, 04 Oct 2025 04:37:39 +0000
Message-ID: <318772.rc2403746020@nixpkgs.nixlore.dev>
In-Reply-To: <318772.patch.1162c28d3eef@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev> <318772.patch.1162c28d3eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772#discussion_r2403746020
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      kirigami2
> +    ]
> +    ++ lib.optionals (qtMajorVersion == "6") [
> +      qtsvg
> +      kcolorscheme
> +      kconfig
> +      kcoreaddons
> +      kdecoration

Duplicate input, it's already in the common package list above

```suggestion
```
