From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 09:28:04 +0000
Message-ID: <324693.rc1685693925@nixpkgs.nixlore.dev>
In-Reply-To: <324693.rc1685568460@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.rc1685568460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685693925
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
> @@ -45,5 +45,6 @@ stdenv.mkDerivation rec {
>      license = with licenses; [ gpl3 lgpl3 ];
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ ];
> +    broken = true;

Update: I have finished updating `libvmi`. It was less trivial than I expected; it required a Makefile patch and a new package: `libkvmi`. Once this PR is merged, we can clean up and merge #328873.
