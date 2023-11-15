From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-system-tools: init at unstable-2023-11-14
Date: Wed, 15 Nov 2023 00:07:11 +0000
Message-ID: <267507.rc1393464545@nixpkgs.nixlore.dev>
In-Reply-To: <267507.patch.a13af820d29d@nixpkgs.nixlore.dev>
References: <267507@nixpkgs.nixlore.dev> <267507.patch.a13af820d29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267507#discussion_r1393464545
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-system-tools/package.nix b/pkgs/by-name/fr/framework-system-tools/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    udev
> +  ];
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Would always be better if we can convince upstream to switch to crates.io releases. Maybe ask them nicely, but it should not block the merging of this PR.
