From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{kokoro, misaki}: init at 0-unstable-2025-06-16
Date: Tue, 17 Jun 2025 12:47:54 +0000
Message-ID: <417378.rc2152185817@nixpkgs.nixlore.dev>
In-Reply-To: <417378.patch.1bd1a4c5fa21@nixpkgs.nixlore.dev>
References: <417378@nixpkgs.nixlore.dev> <417378.patch.1bd1a4c5fa21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417378#discussion_r2152185817
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kokoro/default.nix b/pkgs/development/python-modules/kokoro/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "test_stft_reconstruction"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "kokoro"
> +  ];
> +
> +  meta = with lib; {

We're removing `with lib;` 

https://github.com/NixOS/nixpkgs/pull/417506
