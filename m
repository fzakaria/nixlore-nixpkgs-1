From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: add 'draw.io' to description to improve search discoverability
Date: Mon, 17 Mar 2025 13:31:47 +0000
Message-ID: <390639.rc1998740678@nixpkgs.nixlore.dev>
In-Reply-To: <390639.patch.da737021af3d@nixpkgs.nixlore.dev>
References: <390639@nixpkgs.nixlore.dev> <390639.patch.da737021af3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390639#discussion_r1998740678
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -128,7 +128,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with lib; {
> -    description = "Desktop application for creating diagrams";
> +    description = "Desktop application version of draw.io for creating diagrams";

```suggestion
    description = "Desktop version of draw.io for creating diagrams";
```
