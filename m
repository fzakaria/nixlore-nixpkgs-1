From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Sat, 28 Dec 2024 03:03:58 +0000
Message-ID: <368404.r2524467639@nixpkgs.nixlore.dev>
In-Reply-To: <368404@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#pullrequestreview-2524467639
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ nix-build -A ghostty --eval-system x86_64-linux
/nix/store/581anvgyq96jsams23xz85h5brr04jaq-ghostty-1.0.0
$ nix-build -A ghostty --eval-system aarch64-linux
/nix/store/2xdmahyczwsaabivpqzz30smfjvimc4n-ghostty-1.0.0
```

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
