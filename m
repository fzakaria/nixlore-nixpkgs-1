From: "JoaquinTrinanes" <JoaquinTrinanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: 0.99.0 -> 0.99.1
Date: Mon, 21 Oct 2024 08:23:44 +0000
Message-ID: <350114.rc1808319226@nixpkgs.nixlore.dev>
In-Reply-To: <350114.rc1808041050@nixpkgs.nixlore.dev>
References: <350114@nixpkgs.nixlore.dev> <350114.rc1808041050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350114#discussion_r1808319226
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/highlight.nix b/pkgs/shells/nushell/plugins/highlight.nix
> @@ -9,15 +9,15 @@
> [...]
> -    hash = "sha256-G669d13JBLdy/1RUXtgZkiQhjgn3SqV34VlLbQoVOzc=";
> +    hash = "sha256-rYS5Nqk+No1BhmEPzl+MX+aCH8fzHqdp8U8PKYSWVcc=";
>    };
> -  cargoHash = "sha256-ZZyxRiAaazLIwWtl9f30yp94HiKao3ZlYJ6B/vK14jc=";
> +  cargoHash = "sha256-VHx+DLS+v4p++KI+ZLzJpFk4A5Omwy6E0vJ/lgP3pC0=";
>  
>    nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
>    buildInputs = [ ];

I added both `Framework` and `IOKit` as both are used in the other plugins. I added them to the `units` plugin too because it'll probably break the same way (can't test it as I don't have a darwin system)
