From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 06 Oct 2026 12:14:48 +0000
Message-ID: <371092.rc4195088056@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc4112405814@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc4112405814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r4195088056
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -159,6 +163,13 @@ rec {
>      config = "i686-unknown-linux-musl";
>    };
>  
> +  x86_64-linux-mlibc = {
> +    config = "x86_64-unknown-linux-mlibc";
> +  };
> +  i686-linux-mlibc = {

It has been fixed
