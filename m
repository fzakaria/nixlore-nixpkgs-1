From: "NateEag" <NateEag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6
Date: Wed, 15 Jan 2025 03:38:20 +0000
Message-ID: <357145.rc1915900270@nixpkgs.nixlore.dev>
In-Reply-To: <357145.rc1904114687@nixpkgs.nixlore.dev>
References: <357145@nixpkgs.nixlore.dev> <357145.rc1904114687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357145#discussion_r1915900270
X-GitHub-Login: NateEag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/man/man1"
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    # hformat fails if HOME is not set.
> +    export HOME=.

Ahh, I was wondering what the right approach to this was. Thank you!
