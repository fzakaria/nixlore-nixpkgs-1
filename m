From: "kdhingra307" <kdhingra307@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.1
Date: Sun, 11 Aug 2024 20:08:48 +0000
Message-ID: <318292.rc1713049950@nixpkgs.nixlore.dev>
In-Reply-To: <318292.rc1662353649@nixpkgs.nixlore.dev>
References: <318292@nixpkgs.nixlore.dev> <318292.rc1662353649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318292#discussion_r1713049950
X-GitHub-Login: kdhingra307
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +, fetchzip
> +}:
> +
> +buildGoModule rec {
> +  pname = "flytectl";
> +  version = "0.8.24";
> +
> +  src = fetchzip {

@Aleksanaa done
