From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sst: init at 0.0.246
Date: Tue, 09 Apr 2024 10:21:34 +0000
Message-ID: <300478.rc1557392673@nixpkgs.nixlore.dev>
In-Reply-To: <300478.patch.e0e6cefba89a@nixpkgs.nixlore.dev>
References: <300478@nixpkgs.nixlore.dev> <300478.patch.e0e6cefba89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300478#discussion_r1557392673
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sst/package.nix b/pkgs/by-name/ss/sst/package.nix
> @@ -0,0 +1,32 @@
> +{ pkgs
> +, lib
> +, fetchFromGitHub
> +, buildGoModule
> +,
> +}:
> +buildGoModule rec {
> +  pname = "sst";

I'd suggest `sst-ion` or `ion-sst`
