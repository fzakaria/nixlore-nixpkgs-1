From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mockoon: 6.1.0 -> 8.1.1
Date: Sat, 01 Jun 2024 23:25:49 +0000
Message-ID: <306091.rc1623296706@nixpkgs.nixlore.dev>
In-Reply-To: <306091.patch.eb3b9c07313c@nixpkgs.nixlore.dev>
References: <306091@nixpkgs.nixlore.dev> <306091.patch.eb3b9c07313c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306091#discussion_r1623296706
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mockoon/default.nix b/pkgs/tools/networking/mockoon/default.nix
> @@ -1,15 +1,16 @@
>  { lib
>  , appimageTools
>  , fetchurl
> +, nix-update-script

```suggestion
```

Please either remove it or use it
