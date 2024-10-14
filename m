From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Mon, 14 Oct 2024 23:17:28 +0000
Message-ID: <348588.rc1800221930@nixpkgs.nixlore.dev>
In-Reply-To: <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1800221930
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,106 @@
> [...]
> +        StateDirectoryMode = "0700";
> +        WorkingDirectory = cfg.settings.swappath;
> +      };
> +    };
> +  };
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ phanirithvij ];

Please add myself as a maintainer:
```suggestion
    maintainers = with lib.maintainers; [ phanirithvij Luflosi ];
```
