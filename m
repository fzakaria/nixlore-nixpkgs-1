From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Mon, 28 Oct 2024 21:45:40 +0000
Message-ID: <335846.rc1819811603@nixpkgs.nixlore.dev>
In-Reply-To: <335846.rc1819725921@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.rc1819725921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1819811603
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    # docs
> +    gzip -k doc/man/autotier.8
> +    installManPage doc/man/autotier.8.gz
> +
> +    # Completions
> +    mkdir -p $out/share/bash-completion/completions
> +    cp doc/completion/*.bash-completion $out/share/bash-completion/completions/

I didn't bother bc it's copying two files but i can mrke it use that if you want
