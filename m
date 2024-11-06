From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmtrans: init at 1.2, libbassmidi: init at 2.4.15.3
Date: Wed, 06 Nov 2024 15:52:37 +0000
Message-ID: <321129.rc1831284574@nixpkgs.nixlore.dev>
In-Reply-To: <321129.rc1698374405@nixpkgs.nixlore.dev>
References: <321129@nixpkgs.nixlore.dev> <321129.rc1698374405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321129#discussion_r1831284574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vg/vgmtrans/package.nix b/pkgs/by-name/vg/vgmtrans/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "1.1-unstable-2024-07-31";
> +
> +  src = fetchFromGitHub {
> +    owner = "vgmtrans";
> +    repo = "vgmtrans";
> +    rev = "9de4c06b03f8c9ec9ecb5c81dfcb53d1b8f75bbe";
> +    hash = "sha256-689ceDbQrifH64eA79fCpa+eB70gJYKSyiZDlC1HZiA=";
> +    fetchSubmodules = true;

I mean we can symlink them in place but we certainly do not want to use vendored sources for zlib-ng.
