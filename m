From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipboard-jh: 0.9.0.1 -> 0.9.1
Date: Thu, 17 Oct 2024 18:53:24 +0000
Message-ID: <349156.rc1805271852@nixpkgs.nixlore.dev>
In-Reply-To: <349156.patch.3f5a08f36da6@nixpkgs.nixlore.dev>
References: <349156@nixpkgs.nixlore.dev> <349156.patch.3f5a08f36da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349156#discussion_r1805271852
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clipboard-jh/default.nix b/pkgs/tools/misc/clipboard-jh/default.nix
> @@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
>      cmake
>      pkg-config
>      wayland-scanner
> +    openssl

openssl should be in buildInputs.
