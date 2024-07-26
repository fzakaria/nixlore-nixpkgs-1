From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolong: init at 1.4.0
Date: Fri, 26 Jul 2024 21:49:53 +0000
Message-ID: <327803.rc1693633959@nixpkgs.nixlore.dev>
In-Reply-To: <327803.patch.f5371064183a@nixpkgs.nixlore.dev>
References: <327803@nixpkgs.nixlore.dev> <327803.patch.f5371064183a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327803#discussion_r1693633959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toolong/package.nix b/pkgs/by-name/to/toolong/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  python3Packages,

```suggestion
  python311Packages,
```
we probably want to use 3.11 until treesitter works with 3.12
