From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chez: 9.6.4 -> 10.0.0
Date: Thu, 22 Feb 2024 03:21:10 +0000
Message-ID: <290523.rc1498564622@nixpkgs.nixlore.dev>
In-Reply-To: <290523.patch.2a58797444db@nixpkgs.nixlore.dev>
References: <290523@nixpkgs.nixlore.dev> <290523.patch.2a58797444db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290523#discussion_r1498564622
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chez/default.nix b/pkgs/development/compilers/chez/default.nix
> @@ -64,12 +57,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>    meta = {
>      description  = "A powerful and incredibly fast R6RS Scheme compiler";
>      homepage     = "https://cisco.github.io/ChezScheme/";
>      license      = lib.licenses.asl20;
>      maintainers  = with lib.maintainers; [ thoughtpolice ];
>      platforms    = lib.platforms.unix;
>      badPlatforms = [ "aarch64-linux" "aarch64-darwin" ];

Actually, I think both of these platforms should work now. We can file a follow up PR, or you can kill this line if you want to let borg test it for you, I guess.
