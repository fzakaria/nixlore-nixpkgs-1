From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Mon, 16 Sep 2024 11:14:25 +0000
Message-ID: <341856.rc1760956216@nixpkgs.nixlore.dev>
In-Reply-To: <341856.rc1760800491@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.rc1760800491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760956216
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "muse-sounds-manager";
> +  version = "1.1.0.587";
> +
> +  # Use web.archive.org since the upstream does not provide a stable
> +  # (versioned) URL.  To see if there are new versions, visit

I have reworded this a bit to make it more clear.
