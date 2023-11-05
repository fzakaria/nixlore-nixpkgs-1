From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-english-wordnet: init at 2022
Date: Sun, 05 Nov 2023 17:02:09 +0000
Message-ID: <265692.rc1382610469@nixpkgs.nixlore.dev>
In-Reply-To: <265692.patch.c29182bbb1c8@nixpkgs.nixlore.dev>
References: <265692@nixpkgs.nixlore.dev> <265692.patch.c29182bbb1c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265692#discussion_r1382610469
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-english-wordnet/package.nix b/pkgs/by-name/op/open-english-wordnet/package.nix
> @@ -0,0 +1,73 @@
> +{ lib
> +, fetchFromGitHub
> +, fetchpatch
> +, gzip
> +, python3
> +, stdenvNoCC
> +, ... }:

```suggestion
}:
```
