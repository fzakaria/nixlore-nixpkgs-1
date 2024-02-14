From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: unstable-2023-11-20 -> 0.9.3
Date: Wed, 14 Feb 2024 03:56:32 +0000
Message-ID: <288698.rc1488854774@nixpkgs.nixlore.dev>
In-Reply-To: <288698.patch.fa9b05bc7907@nixpkgs.nixlore.dev>
References: <288698@nixpkgs.nixlore.dev> <288698.patch.fa9b05bc7907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288698#discussion_r1488854774
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -10,13 +10,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "ajeetdsouza";
>      repo = "zoxide";
> -    rev = "3022cf3686b85288e6fbecb2bd23ad113fd83f3b";
> -    sha256 = "sha256-ut+/F7cQ5Xamb7T45a78i0mjqnNG9/73jPNaDLxzAx8=";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-dxdBXoV9X2oA5ig6PK/GuNLRRzO1E0zHJwVFQp7GY2g=";

```suggestion
    hash = "sha256-dxdBXoV9X2oA5ig6PK/GuNLRRzO1E0zHJwVFQp7GY2g=";
```
I'd like to modernize this.
