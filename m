From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: fix build
Date: Sat, 20 Jan 2024 11:24:04 +0000
Message-ID: <282063.rc1460383727@nixpkgs.nixlore.dev>
In-Reply-To: <282063.rc1460378341@nixpkgs.nixlore.dev>
References: <282063@nixpkgs.nixlore.dev> <282063.rc1460378341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282063#discussion_r1460383727
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nsjail/default.nix b/pkgs/tools/security/nsjail/default.nix
> @@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libnl protobuf protobufc ];
>    enableParallelBuilding = true;
>  
> +  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];

all good, than you for explanation
