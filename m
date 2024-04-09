From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemu: init at 3.3.1
Date: Tue, 09 Apr 2024 07:12:59 +0000
Message-ID: <302407.rc1557065736@nixpkgs.nixlore.dev>
In-Reply-To: <302407.patch.5005f0f0b29c@nixpkgs.nixlore.dev>
References: <302407@nixpkgs.nixlore.dev> <302407.patch.5005f0f0b29c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302407#discussion_r1557065736
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemu/package.nix b/pkgs/by-name/ne/nemu/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ncurses
> +    openssl
> +    sqlite
> +  ];
> +
> +  meta = {
> +    description = "Ncurses UI for QEMU";
> +    homepage = "https://github.com/nemuTUI/nemu";

```suggestion
    homepage = "https://github.com/nemuTUI/nemu";
    changelog = ...
```
