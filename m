From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: init at 25.2
Date: Sat, 22 Mar 2025 12:43:05 +0000
Message-ID: <391729.rc2008764583@nixpkgs.nixlore.dev>
In-Reply-To: <391729.patch.3b5793deb59c@nixpkgs.nixlore.dev>
References: <391729@nixpkgs.nixlore.dev> <391729.patch.3b5793deb59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729#discussion_r2008764583
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +      gpl3Plus
> +      publicDomain
> +    ];
> +    maintainers = with lib.maintainers; [
> +      qbisi
> +    ];
> +    # Programs/TeXAndFriends/Knuth/mf/mf.p ! Sorry, stack capacity exceeded. (l.45895)
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
```

platforms is already set to linux only.
