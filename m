From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.1
Date: Tue, 02 Jul 2024 11:31:03 +0000
Message-ID: <318292.rc1662353649@nixpkgs.nixlore.dev>
In-Reply-To: <318292.patch.e15413b64097@nixpkgs.nixlore.dev>
References: <318292@nixpkgs.nixlore.dev> <318292.patch.e15413b64097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318292#discussion_r1662353649
X-GitHub-Login: Aleksanaa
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

Please use `fetchFromGitHub`: https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
