From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2025.1.1 -> 2025.2.0
Date: Thu, 13 Feb 2025 16:48:40 +0000
Message-ID: <381008.rc1954870146@nixpkgs.nixlore.dev>
In-Reply-To: <381008.patch.1d30d4c92426@nixpkgs.nixlore.dev>
References: <381008@nixpkgs.nixlore.dev> <381008.patch.1d30d4c92426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381008#discussion_r1954870146
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -32,17 +34,16 @@ let
>      }
>      .${stdenv.hostPlatform.parsed.cpu.name}
>        or (throw "bitwarden-desktop: unsupported CPU family ${stdenv.hostPlatform.parsed.cpu.name}");
> -

Let's not make random whitespace changes.
