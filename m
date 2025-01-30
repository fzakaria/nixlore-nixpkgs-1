From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isd: init at 0.2.0
Date: Thu, 30 Jan 2025 00:48:07 +0000
Message-ID: <377289.rc1934864626@nixpkgs.nixlore.dev>
In-Reply-To: <377289.patch.d794ff4d953e@nixpkgs.nixlore.dev>
References: <377289@nixpkgs.nixlore.dev> <377289.patch.d794ff4d953e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377289#discussion_r1934864626
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isd/package.nix b/pkgs/by-name/is/isd/package.nix
> @@ -0,0 +1,61 @@
> +{
> +  lib,
> +  python3,

```suggestion
  python3Packages,
```

For better cross compilation support.
