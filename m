From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokey: 0.1.2-unstable-2023-11-16 -> 0.1.3
Date: Sun, 06 Oct 2024 13:43:31 +0000
Message-ID: <346749.rc1789093238@nixpkgs.nixlore.dev>
In-Reply-To: <346749.patch.d64df4f67e37@nixpkgs.nixlore.dev>
References: <346749@nixpkgs.nixlore.dev> <346749.patch.d64df4f67e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346749#discussion_r1789093238
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gokey/package.nix b/pkgs/by-name/go/gokey/package.nix
> @@ -1,16 +1,18 @@
>  { lib, buildGoModule, fetchFromGitHub }:
> -buildGoModule {
> +buildGoModule rec {
>    pname = "gokey";
> -  version = "0.1.2-unstable-2023-11-16";
> +  version = "0.1.3";
> +
> +  patches = [ ./version.patch ];

Try to upstream this patch if you are willing to.
