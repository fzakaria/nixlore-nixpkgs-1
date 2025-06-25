From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comaps: init at 2025.08.13-8
Date: Wed, 25 Jun 2025 13:42:36 +0000
Message-ID: <419820.rc2166755445@nixpkgs.nixlore.dev>
In-Reply-To: <419820.patch.8852657baec9@nixpkgs.nixlore.dev>
References: <419820@nixpkgs.nixlore.dev> <419820.patch.8852657baec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419820#discussion_r2166755445
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  cmake,
> +  git,
> +  qt6,
> +  python3,
> +  boost,
> +
> +  xorg,

```suggestion
  libXrandr,
  libXinerama,
  libXcursor,
```
