From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma,prisma-engines: 6.0.1 -> 6.3.0
Date: Fri, 24 Jan 2025 18:15:41 +0000
Message-ID: <376285.rc1929070335@nixpkgs.nixlore.dev>
In-Reply-To: <376285.patch.25da5a11a64d@nixpkgs.nixlore.dev>
References: <376285@nixpkgs.nixlore.dev> <376285.patch.25da5a11a64d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376285#discussion_r1929070335
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -1,39 +1,28 @@
> [...]
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [
> -    openssl
> -    protobuf
> -  ];
> +  buildInputs = [ openssl protobuf ];

protobuf is not used anymore starting with Prisma 6.1
