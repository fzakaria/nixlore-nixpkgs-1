From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 21:32:35 +0000
Message-ID: <307880.rc1676951983@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1676858012@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1676858012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676951983
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +
> +  meta = {
> +    description = "The classic linker for Darwin";
> +    homepage = "https://opensource.apple.com/releases/";
> +    license = lib.licenses.apple-psl20;
> +    mainProgram = "ld";
> +    maintainers = with lib.maintainers; [ reckenrode ];
> +    platforms = lib.platforms.darwin; # Porting to other platforms is complete. Support only Darwin for now.

That’s a typo. It should be “incomplete”.
