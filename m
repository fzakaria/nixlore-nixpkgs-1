From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grow-partition: Resize partition online instead of in initrd
Date: Thu, 19 Oct 2023 17:27:58 +0000
Message-ID: <261449.rc1365891273@nixpkgs.nixlore.dev>
In-Reply-To: <261449.patch.b756441de221@nixpkgs.nixlore.dev>
References: <261449@nixpkgs.nixlore.dev> <261449.patch.b756441de221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261449#discussion_r1365891273
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grow-partition.nix b/nixos/tests/grow-partition.nix
> @@ -0,0 +1,84 @@
> [...]
> +      copyChannel = false;
> +    };
> +  };
> +in
> +{
> +  name = "grow-partition";
> +
> +  meta.maintainers = with lib.maintainers; [ nikstur ];

```suggestion
  meta.maintainers = with lib.maintainers; [ arianvp ];
```
