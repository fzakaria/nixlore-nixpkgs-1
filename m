From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Mon, 03 Jun 2024 11:12:56 +0000
Message-ID: <316252.rc1624242123@nixpkgs.nixlore.dev>
In-Reply-To: <316252.patch.0cfd2978d6b2@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev> <316252.patch.0cfd2978d6b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#discussion_r1624242123
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otree/package.nix b/pkgs/by-name/ot/otree/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  cargoLock = {
> +    lockFile = src + "/Cargo.lock";
> +    outputHashes = {
> +      "tui-tree-widget-0.19.0" = "sha256-icHGxbqRqEo3XXst3SGJ5q6G3fg6In0Lk6vXdJtJTvc=";
> +    };
> +  };
> +
> +  doCheck = false; # there's no tests

Minor correction of grammar
```suggestion
  doCheck = false; # there are no tests
```
