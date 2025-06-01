From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mountns: init at 0.1.1
Date: Sun, 01 Jun 2025 09:28:45 +0000
Message-ID: <412779.rc2118937305@nixpkgs.nixlore.dev>
In-Reply-To: <412779.rc2118392720@nixpkgs.nixlore.dev>
References: <412779@nixpkgs.nixlore.dev> <412779.rc2118392720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412779#discussion_r2118937305
X-GitHub-Login: eduarrrd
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

Done but do you have a reference? A quick search came up with https://github.com/NixOS/nixpkgs/issues/315337 and the preference is not quite obvious to me.
