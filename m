From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldboot: init at 0.0.10
Date: Tue, 11 Mar 2025 06:48:40 +0000
Message-ID: <387127.rc1988512299@nixpkgs.nixlore.dev>
In-Reply-To: <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
References: <387127@nixpkgs.nixlore.dev> <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387127#discussion_r1988512299
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = with pkgs; [ pkg-config ];
> +  buildInputs = with pkgs; [
> +    zstd
> +    OVMF
> +    qemu
> +    qemu-utils
> +    openssl
> +  ];

I thnk this part should be after `src`. It should roughtly follow the phases (think of it like this: you want to know what are your sources before how to build them)
