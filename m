From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-intro-and-ref: init at 0.0-unstable-2024-08-31
Date: Tue, 29 Oct 2024 10:40:46 +0000
Message-ID: <349765.rc1820553116@nixpkgs.nixlore.dev>
In-Reply-To: <349765.patch.4a78c0e98245@nixpkgs.nixlore.dev>
References: <349765@nixpkgs.nixlore.dev> <349765.patch.4a78c0e98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349765#discussion_r1820553116
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  nix-update-script,
> +}:
> +let
> +  rev = "62962013107481127176ef04d69826e41f51313c";
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "c-intro-and-ref";
> +  version = "0.0-unstable-2024-08-31";

FYI, `0.0` is not a tag, so update scripts are unable to preserve it.
