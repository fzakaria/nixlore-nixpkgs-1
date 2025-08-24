From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgp: 2.3 -> 2.5
Date: Sun, 24 Aug 2025 12:38:09 +0000
Message-ID: <389014.rc2296644935@nixpkgs.nixlore.dev>
In-Reply-To: <389014.patch.81d0aed5d0bc@nixpkgs.nixlore.dev>
References: <389014@nixpkgs.nixlore.dev> <389014.patch.81d0aed5d0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389014#discussion_r2296644935
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
> @@ -18,21 +19,23 @@
>    libxcb,
>    libXi,
>    libxkbcommon,
> +  libxml2,

```suggestion
  libxml2_13,
```
