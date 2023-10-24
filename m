From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Tue, 24 Oct 2023 13:09:48 +0000
Message-ID: <262594.rc1370130746@nixpkgs.nixlore.dev>
In-Reply-To: <262594.rc1369267868@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.rc1369267868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1370130746
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -5,37 +5,63 @@
> [...]
> +  pname = "wolfssl-${variant}";
>    version = "5.6.3";
>  
>    src = fetchFromGitHub {
>      owner = "wolfSSL";
>      repo = "wolfssl";
> -    rev = "refs/tags/v${version}-stable";
> +    rev = "refs/tags/v5.6.3-stable";

OK, I reverted the change I made based on Sandro's review.
However, I am not sure if there is a way to satisfy you both when it comes to this.
