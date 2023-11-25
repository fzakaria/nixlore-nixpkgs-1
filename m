From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init programs.gns3
Date: Sat, 25 Nov 2023 23:08:23 +0000
Message-ID: <270005.rc1405256481@nixpkgs.nixlore.dev>
In-Reply-To: <270005.patch.27f62184229e@nixpkgs.nixlore.dev>
References: <270005@nixpkgs.nixlore.dev> <270005.patch.27f62184229e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270005#discussion_r1405256481
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gns3.nix b/nixos/modules/programs/gns3.nix
> @@ -0,0 +1,110 @@
> [...]
> +      cfg.terminalPackage
> +    ];
> +
> +  };
> +
> +  meta.maintainers = with maintainers; [ loveisgrief ];
> +}
> +

```suggestion
```
