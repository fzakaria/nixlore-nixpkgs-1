From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Treewide: remove inactive maintainer viric
Date: Sun, 28 Jul 2024 14:21:04 +0000
Message-ID: <330232.rc1694257195@nixpkgs.nixlore.dev>
In-Reply-To: <330232@nixpkgs.nixlore.dev>
References: <330232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330232#discussion_r1694257195
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsync/package.nix b/pkgs/by-name/zs/zsync/package.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://zsync.moria.org.uk/";
>      description = "File distribution system using the rsync algorithm";
>      license = licenses.artistic2;
> -    maintainers = with maintainers; [ viric ];
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = [ ];
```
