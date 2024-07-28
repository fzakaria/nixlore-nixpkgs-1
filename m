From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Treewide: remove inactive maintainer viric
Date: Sun, 28 Jul 2024 14:25:04 +0000
Message-ID: <330232.rc1694257946@nixpkgs.nixlore.dev>
In-Reply-To: <330232.patch.9a624d10e33c@nixpkgs.nixlore.dev>
References: <330232@nixpkgs.nixlore.dev> <330232.patch.9a624d10e33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330232#discussion_r1694257946
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btar/default.nix b/pkgs/tools/backup/btar/default.nix
> @@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.gpl3Plus;
>      homepage = "https://viric.name/cgi-bin/btar";
>      platforms = platforms.all;
> -    maintainers = with maintainers; [ viric ];
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = [ ];
```
