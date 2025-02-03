From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.13.0 -> 1.20.0
Date: Mon, 03 Feb 2025 20:46:47 +0000
Message-ID: <379175.rc1940002180@nixpkgs.nixlore.dev>
In-Reply-To: <379175.patch.7f70c8136e22@nixpkgs.nixlore.dev>
References: <379175@nixpkgs.nixlore.dev> <379175.patch.7f70c8136e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379175#discussion_r1940002180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -29,21 +29,16 @@
> [...]
>  
>    patches = [
> -    # backport patch to fix build with latest liburcu
> -    (fetchpatch {
> -      url = "https://github.com/koverstreet/bcachefs-tools/commit/634c812a1ed05de8e3d1dc146eed95b942e1e38d.patch";
> -      hash = "sha256-AL+nflQHKIwzI35NXZG2rniNjUfgLmv3osHHdpB1cGs=";
> -    })
>    ];

```suggestion
```
