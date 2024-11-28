From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.vinyldns: init at 0.10.3
Date: Thu, 28 Nov 2024 23:23:12 +0000
Message-ID: <359927.rc1862754075@nixpkgs.nixlore.dev>
In-Reply-To: <359927.patch.32e31eed84c5@nixpkgs.nixlore.dev>
References: <359927@nixpkgs.nixlore.dev> <359927.patch.32e31eed84c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359927#discussion_r1862754075
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -1363,6 +1363,15 @@
>      "spdx": "MPL-2.0",
>      "vendorHash": "sha256-xZTd/L5ZRTRuDsdyNZEZPmlOu9nUIAE5W1UG94aOS/o="
>    },
> +  "vinyldns": {
> +    "hash": "sha256-ow+o9fRw/t2i4N65zuVFbfPb68ZUcJfNB5ARYqRTsIs=",
> +    "homepage":  "https://registry.terraform.io/providers/vinyldns/vinyldns",

```suggestion
    "homepage": "https://registry.terraform.io/providers/vinyldns/vinyldns",
```
