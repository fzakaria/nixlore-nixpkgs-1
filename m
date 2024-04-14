From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jfrog-cli: 2.52.10 -> 2.55.0
Date: Sun, 14 Apr 2024 01:30:08 +0000
Message-ID: <301375.rc1564369756@nixpkgs.nixlore.dev>
In-Reply-To: <301375.patch.706b9c23c918@nixpkgs.nixlore.dev>
References: <301375@nixpkgs.nixlore.dev> <301375.patch.706b9c23c918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301375#discussion_r1564369756
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/jfrog-cli/default.nix b/pkgs/tools/misc/jfrog-cli/default.nix
> @@ -1,17 +1,18 @@
> [...]
>      owner = "jfrog";
>      repo = "jfrog-cli";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-sqKlYHOpjIxNff1QK540Xxqr7w+WZ+pZXgfAKjRbMuM=";
> +    hash = "sha256-GwhEkoPHBsWyEO0H7BU7HM6t8aJ6iNKktkYiyFj9c80=";
>    };
>  
>    vendorHash = "sha256-Cm6Wu2U2i6WZfps1WLAjYuVZZ1y7J4WXFLmX2bkevd4=";

4 neutral checks, doesn't look good. Does this need to be updated as well?
