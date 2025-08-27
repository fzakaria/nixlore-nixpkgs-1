From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Wed, 27 Aug 2025 03:27:39 +0000
Message-ID: <306767.rc2302745548@nixpkgs.nixlore.dev>
In-Reply-To: <306767.rc2302722857@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.rc2302722857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2302745548
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +      Supported romIDs are `${lib.generators.toPretty { } roms}`.
> +    '';
> +    homepage = "https://github.com/fgsfdsfgs/perfect_dark/";
> +    license = with lib.licenses; [
> +      # perfect_dark, khrplatform.h, port/fast3d
> +      mit
> +      # tools/mkrom/gzip
> +      gpl3Plus

`mkrom` vendors some of the source code of `gzip`. There's also the `gzip` executable itself in the repo. I'm not sure it's worth dealing with this right now, but maybe in a future PR?
