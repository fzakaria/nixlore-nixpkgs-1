From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nibtools: init at unstable-2024-02-22
Date: Sun, 28 Apr 2024 21:16:46 +0000
Message-ID: <291564.rc1582395295@nixpkgs.nixlore.dev>
In-Reply-To: <291564.patch.6368a5e1afc9@nixpkgs.nixlore.dev>
References: <291564@nixpkgs.nixlore.dev> <291564.patch.6368a5e1afc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291564#discussion_r1582395295
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nibtools/package.nix b/pkgs/by-name/ni/nibtools/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +, fetchFromGitHub
> +, opencbm
> +, cc65
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "nibtools";
> +  version = "unstable-2024-02-22";

please prefix the version with a 0 or the last stable version
