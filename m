From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpls: 0.1.14 -> 0.1.15
Date: Tue, 29 Oct 2024 07:45:54 +0000
Message-ID: <349717.rc1820282448@nixpkgs.nixlore.dev>
In-Reply-To: <349717.rc1817426238@nixpkgs.nixlore.dev>
References: <349717@nixpkgs.nixlore.dev> <349717.rc1817426238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349717#discussion_r1820282448
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls-bin/update.py b/pkgs/by-name/st/starpls-bin/update.py
> @@ -0,0 +1,50 @@
> [...]
> +    }
> +
> +    for k, v in platforms.items():
> +        url = "https://github.com/withered-magic/starpls/releases/download/v{}/starpls-{}".format(
> +            version, v
> +        )
> +
> +        h = hashlib.sha256()

I referred to this part. https://github.com/NixOS/nixpkgs/blob/18536bf04cd71abd345f9579158841376fdd0c5a/pkgs/games/papermc/update.py#L128. I'm not sure how to make it better, do you have any suggestions? `nix-prefetch-url`?
