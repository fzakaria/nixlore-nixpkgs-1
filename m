From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bkcrack: 1.6.0 -> 1.6.1
Date: Tue, 23 Jan 2024 11:15:36 +0000
Message-ID: <283158.rc1463116450@nixpkgs.nixlore.dev>
In-Reply-To: <283158.patch.3904424ff0cc@nixpkgs.nixlore.dev>
References: <283158@nixpkgs.nixlore.dev> <283158.patch.3904424ff0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283158#discussion_r1463116450
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bkcrack/default.nix b/pkgs/tools/security/bkcrack/default.nix
> @@ -2,33 +2,42 @@
> [...]
>  
> +  doCheck = true;
> +
>    meta = with lib; {
>      description = "Crack legacy zip encryption with Biham and Kocher's known plaintext attack";
>      homepage = "https://github.com/kimci86/bkcrack";
>      license = licenses.zlib;
>      platforms = platforms.unix;

you can also add mainProgram
