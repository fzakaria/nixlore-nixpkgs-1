From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atproto-goat: init at 0-unstable-2024-10-08
Date: Tue, 29 Oct 2024 16:50:34 +0000
Message-ID: <351549.rc1821206095@nixpkgs.nixlore.dev>
In-Reply-To: <351549.rc1817987828@nixpkgs.nixlore.dev>
References: <351549@nixpkgs.nixlore.dev> <351549.rc1817987828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351549#discussion_r1821206095
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atproto-goat/package.nix b/pkgs/by-name/at/atproto-goat/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    homepage = "https://github.com/bluesky-social/indigo/blob/main/cmd/goat/README.md";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainer = with lib.maintainers; [ pyrox0 ];
> +    mainProgram = "goat";
> +    platforms = lib.platforms.all;

Fixed
