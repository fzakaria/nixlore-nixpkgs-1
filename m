From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skypeexport: fix build against Boost >= 1.85
Date: Sun, 04 May 2025 07:16:42 +0000
Message-ID: <403990.rc2072540197@nixpkgs.nixlore.dev>
In-Reply-To: <403990.patch.2545e768530d@nixpkgs.nixlore.dev>
References: <403990@nixpkgs.nixlore.dev> <403990.patch.2545e768530d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403990#discussion_r2072540197
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skypeexport/package.nix b/pkgs/by-name/sk/skypeexport/package.nix
> @@ -26,18 +26,27 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  postPatch = ''
> +    # fix build against Boost >= 1.85
> +    # https://github.com/Temptin/SkypeExport/pull/24

```suggestion
  # fix build against Boost >= 1.85
  # https://github.com/Temptin/SkypeExport/pull/24
  postPatch = ''
```
