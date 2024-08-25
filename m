From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-redis: init at 4.3.1
Date: Sun, 25 Aug 2024 13:47:17 +0000
Message-ID: <275738.c2308852159@nixpkgs.nixlore.dev>
In-Reply-To: <275738@nixpkgs.nixlore.dev>
References: <275738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275738#issuecomment-2308852159
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the formatting error.
```
pkgs/by-name/cp/cpp-redis/package.nix: not formatted
Some new/changed Nix files are not properly formatted
Please go to the Nixpkgs root directory, run `nix-shell`, then:
nixfmt 'pkgs/by-name/cp/cpp-redis/package.nix'
If you're having trouble, please ping @NixOS/nix-formatting
```

nix-shell && nixfmt is exactly what I did. Shows 0 diff after running this again.
