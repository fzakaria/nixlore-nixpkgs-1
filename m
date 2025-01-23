From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: add u2f support
Date: Thu, 23 Jan 2025 10:10:48 +0000
Message-ID: <375966.rc1926712921@nixpkgs.nixlore.dev>
In-Reply-To: <375966.rc1926544879@nixpkgs.nixlore.dev>
References: <375966@nixpkgs.nixlore.dev> <375966.rc1926544879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375966#discussion_r1926712921
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u2/u2f-emulated/package.nix b/pkgs/by-name/u2/u2f-emulated/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "Agnoctopus";
> +    repo = "u2f-emulated";
> +    rev = "b371044b7a1fa2bc0e4f2d0ee3a6b7482d24041d";
> +    hash = "sha256-ndKxplsniO6ECePHp9/OnxFcYqRlO/poGpLR3pPahSk=";
> +  };
> +
> +  patches = [
> +    ./stdlib.patch

You're right, we don't need it for the qemu patch. I'll split it out to a new PR.
