From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Sun, 15 Sep 2024 22:47:19 +0000
Message-ID: <341856.rc1760373576@nixpkgs.nixlore.dev>
In-Reply-To: <341856.rc1760071647@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.rc1760071647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760373576
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "muse-sounds-manager";
> +  version = "1.1.0.587";
> +
> +  src = fetchurl {
> +    url = "https://web.archive.org/web/20240826143936/https://muse-cdn.com/Muse_Sounds_Manager_Beta.deb";

Thanks for the suggestion! Done. http://web.archive.org/cdx/search/cdx?url=https://muse-cdn.com/Muse_Sounds_Manager_Beta.deb shows that the .deb actually has never changed since it was first archived in 2023 (the hash of the .deb has always been A3NX3WHFZWXCHZVME2ABUL2VRENTWOD5)
