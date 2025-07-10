From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.pocketid: init at 0.1.2
Date: Thu, 10 Jul 2025 12:36:06 +0000
Message-ID: <424036.rc2197612229@nixpkgs.nixlore.dev>
In-Reply-To: <424036.patch.7ccf79b43b5d@nixpkgs.nixlore.dev>
References: <424036@nixpkgs.nixlore.dev> <424036.patch.7ccf79b43b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424036#discussion_r2197612229
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -1029,6 +1029,15 @@
>      "spdx": "MPL-2.0",
>      "vendorHash": "sha256-Koojva0MAw5WC942VbxZ6d1Pf1VwFvJMmp16TsHRS3w="
>    },
> +  "pocketid": {
> +    "hash": "sha256-lXhxW75m4Tam5vyurDDxM4NJ+226VjBrNnNeK1dVZ1o=",
> +    "homepage": "https://github.com/Trozz/terraform-provider-pocketid",

```suggestion
    "homepage": "https://registry.terraform.io/providers/Trozz/pocketid",
```
