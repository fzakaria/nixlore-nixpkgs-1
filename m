From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] journalist: init at 1.0.0-unstable-2024-05-28
Date: Thu, 27 Jun 2024 11:58:41 +0000
Message-ID: <318324.rc1657006632@nixpkgs.nixlore.dev>
In-Reply-To: <318324.rc1656998714@nixpkgs.nixlore.dev>
References: <318324@nixpkgs.nixlore.dev> <318324.rc1656998714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318324#discussion_r1657006632
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/journalist/package.nix b/pkgs/by-name/jo/journalist/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = {
> +    description = "RSS aggregator";
> +    homepage = "https://github.com/mrusme/journalist";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ moraxyc ];
> +    mainProgram = "journalist";
> +    platforms = with lib.platforms; unix ++ windows;
> +    broken = stdenv.isDarwin; # needing some apple_sdk packages

Ah…I don’t have any darwin device, this line is actually suggested by @0x61nas .
https://github.com/NixOS/nixpkgs/pull/318324#discussion_r1632130955
