From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Treewide: remove inactive maintainer viric
Date: Sun, 28 Jul 2024 14:21:33 +0000
Message-ID: <330232.rc1694257285@nixpkgs.nixlore.dev>
In-Reply-To: <330232.patch.9a624d10e33c@nixpkgs.nixlore.dev>
References: <330232@nixpkgs.nixlore.dev> <330232.patch.9a624d10e33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330232#discussion_r1694257285
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vxl/default.nix b/pkgs/development/libraries/vxl/default.nix
> @@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # license appears contradictory; see https://github.com/vxl/vxl/issues/752
>      # (and see https://github.com/InsightSoftwareConsortium/ITK/pull/1920/files for potential patch)
>      license = [ lib.licenses.unfree ];
> -    maintainers = with lib.maintainers; [ viric ];
> +    maintainers = with lib.maintainers; [ ];

```suggestion
    maintainers = [ ];
```
