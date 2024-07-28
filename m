From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Treewide: remove inactive maintainer viric
Date: Sun, 28 Jul 2024 14:25:13 +0000
Message-ID: <330232.rc1694257971@nixpkgs.nixlore.dev>
In-Reply-To: <330232.patch.9a624d10e33c@nixpkgs.nixlore.dev>
References: <330232@nixpkgs.nixlore.dev> <330232.patch.9a624d10e33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330232#discussion_r1694257971
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/pbzip2/default.nix b/pkgs/tools/compression/pbzip2/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://compression.ca/pbzip2/";
>      description = "Parallel implementation of bzip2 for multi-core machines";
>      license = licenses.bsd2;
> -    maintainers = with maintainers; [viric];
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = [ ];
```
