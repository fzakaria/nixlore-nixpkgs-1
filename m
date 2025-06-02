From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mountns: init at 0.1.1
Date: Mon, 02 Jun 2025 03:49:51 +0000
Message-ID: <412779.rc2119969398@nixpkgs.nixlore.dev>
In-Reply-To: <412779.rc2118392720@nixpkgs.nixlore.dev>
References: <412779@nixpkgs.nixlore.dev> <412779.rc2118392720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412779#discussion_r2119969398
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_mountns/package.nix b/pkgs/by-name/pa/pam_mountns/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchFromGitHub,
> +  meson,
> +  ninja,
> +  pkg-config,
> +  pam,
> +}:
> +
> +stdenv.mkDerivation rec {

Did you read through https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370? And, the applicability has been expanded on now.
