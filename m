From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 07:02:35 +0000
Message-ID: <324693.rc1685664505@nixpkgs.nixlore.dev>
In-Reply-To: <324693.rc1685569289@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.rc1685569289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685664505
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
> @@ -28,8 +28,9 @@ stdenv.mkDerivation rec {
>      description = "Libraries required for the higher-level Qubes daemons and tools";
>      homepage = "https://qubes-os.org";
>      license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ _0x4A6F ];
> +    maintainers = with maintainers; [ ];
>      platforms = platforms.linux;
> +    broken = true;

For Qubes, I'm planning to maintain all of the Qubes utilities, including their customised Xen. Similarly, this is temporarily set as broken until this update is merged and I get to work on the Qubes packages.
