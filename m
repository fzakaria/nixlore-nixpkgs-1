From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Fri, 03 Oct 2025 09:00:28 +0000
Message-ID: <371092.rc2401283803@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2202498576@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2202498576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2401283803
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -220,6 +239,10 @@ rec {
>      config = "m68k-unknown-linux-gnu";
>    };
>  
> +  m68k-linux-mlibc = {
> +    config = "m68k-unknown-linux-mlibc";
> +  };
> +

What about loongarch/risc-v?  Examples all introduce Hydra builds, so maybe it would be better to wait until somebody actually has a use for them, so we're not wasting resources on platforms nobody is using.
