From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Sun, 15 Sep 2024 15:11:00 +0000
Message-ID: <341856.rc1760071647@nixpkgs.nixlore.dev>
In-Reply-To: <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760071647
X-GitHub-Login: doronbehar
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

Hmm maybe you could explain why do you use a webarchive? Perhaps it'd be nice to also explain in a comment somewhere how to look up for new versions - in which website.
