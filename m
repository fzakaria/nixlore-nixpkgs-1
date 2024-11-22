From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init at 7.6.15.4102301
Date: Fri, 22 Nov 2024 08:05:25 +0000
Message-ID: <354928.rc1853440295@nixpkgs.nixlore.dev>
In-Reply-To: <354928.patch.f4a94cd4b87a@nixpkgs.nixlore.dev>
References: <354928@nixpkgs.nixlore.dev> <354928.patch.f4a94cd4b87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354928#discussion_r1853440295
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,271 @@
> [...]
> +        "Name[zh_TW]" = "钉钉";
> +      };
> +    })
> +  ];
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ xddxdd ];
> +    description = "DingTalk is an enterprise communication and collaboration platform developed by Alibaba Group";

```suggestion
    description = "Enterprise communication and collaboration platform developed by Alibaba Group";
```
