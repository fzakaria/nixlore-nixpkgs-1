From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/akkoma: Make imports explicit
Date: Sun, 27 Oct 2024 15:19:59 +0000
Message-ID: <320513.rc1818122870@nixpkgs.nixlore.dev>
In-Reply-To: <320513.patch.88b18841422d@nixpkgs.nixlore.dev>
References: <320513@nixpkgs.nixlore.dev> <320513.patch.88b18841422d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320513#discussion_r1818122870
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -1136,6 +1180,6 @@ in {
>      };
>    };
>  
> -  meta.maintainers = with maintainers; [ mvs ];
> +  meta.maintainers = with lib.maintainers; [ mvs tcmal ];

```suggestion
  meta.maintainers = with lib.maintainers; [ mvs ];
```
tcmal is not in the maintainers list since #320858
