From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: 2.12.2 -> 2.13.2
Date: Mon, 14 Oct 2024 20:53:22 +0000
Message-ID: <323882.rc1800127614@nixpkgs.nixlore.dev>
In-Reply-To: <323882.rc1799597707@nixpkgs.nixlore.dev>
References: <323882@nixpkgs.nixlore.dev> <323882.rc1799597707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323882#discussion_r1800127614
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/insulator2/default.nix b/pkgs/applications/misc/insulator2/default.nix
> @@ -11,7 +12,7 @@
>  , perl
>  , cyrus_sasl
>  , stdenv
> -, fixup_yarn_lock
> +, fixup-yarn-lock

fixed
