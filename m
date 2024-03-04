From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashgbx: init at 3.37
Date: Mon, 04 Mar 2024 23:49:04 +0000
Message-ID: <291763.rc1511949616@nixpkgs.nixlore.dev>
In-Reply-To: <291763.patch.c22f28f85a32@nixpkgs.nixlore.dev>
References: <291763@nixpkgs.nixlore.dev> <291763.patch.c22f28f85a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291763#discussion_r1511949616
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashgbx/package.nix b/pkgs/by-name/fl/flashgbx/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "flashgbx";
> +  version = "3.36";
> +
> +  src = fetchFromGitHub {
> +    repo = "FlashGBX";
> +    owner = "lesserkuma";
> +    rev = version;
> +    sha256 = "sha256-MbeQKdmAGt4bTSleU1Dlve7fLDfldS2gIYUCIbgDAk4=";

```suggestion
    hash = "sha256-MbeQKdmAGt4bTSleU1Dlve7fLDfldS2gIYUCIbgDAk4=";
```

this is a small nitpick, but i'm pretty sure the `hash` attribute is preferred these days.
