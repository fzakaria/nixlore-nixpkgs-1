From: "fndov" <fndov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixedit: init at 1.0.0
Date: Thu, 17 Oct 2024 01:31:00 +0000
Message-ID: <349169.rc1803989106@nixpkgs.nixlore.dev>
In-Reply-To: <349169.rc1803938798@nixpkgs.nixlore.dev>
References: <349169@nixpkgs.nixlore.dev> <349169.rc1803938798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349169#discussion_r1803989106
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  coreutils,
> +  makeWrapper,
> +  dialog,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "nixedit";
> +  version = "1.0.0";

Can you be more specific? 1.0.0 is the correct version.
