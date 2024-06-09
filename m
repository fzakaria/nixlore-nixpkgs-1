From: "d4rkstar" <d4rkstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sun, 09 Jun 2024 15:44:21 +0000
Message-ID: <316731.rc1632326794@nixpkgs.nixlore.dev>
In-Reply-To: <316731.rc1632321071@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.rc1632321071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1632326794
X-GitHub-Login: d4rkstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +, coreutils
> +}:
> +
> +let
> +  branch = "3.0.0";
> +  version = "3.0.1-beta.2405292059";
> +in
> +buildGoModule rec {

Hello, that "rec" is needed because the passthru tests inherit pname version;
