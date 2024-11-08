From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cunicu: init at 0.5.53
Date: Fri, 08 Nov 2024 20:20:43 +0000
Message-ID: <354164.rc1835019460@nixpkgs.nixlore.dev>
In-Reply-To: <354164.rc1833997786@nixpkgs.nixlore.dev>
References: <354164@nixpkgs.nixlore.dev> <354164.rc1833997786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354164#discussion_r1835019460
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-y8JyXf+LdquhVr9G5wX1LdMF7wpj5PZG3xXGAWoypzA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    protobuf
> +    protoc-gen-go
> +    protoc-gen-go-grpc

Fixed in 295d96d041d31a0301f5f7b5599a232e5a537f3c
