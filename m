From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simplenote: init at version 2.22.2
Date: Thu, 20 Feb 2025 08:08:34 +0000
Message-ID: <373955.rc1963043435@nixpkgs.nixlore.dev>
In-Reply-To: <373955.patch.7cb83a9460e6@nixpkgs.nixlore.dev>
References: <373955@nixpkgs.nixlore.dev> <373955.patch.7cb83a9460e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373955#discussion_r1963043435
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +let
> +  pname = "simplenote";
> +  version = "2.22.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Automattic/simplenote-electron/releases/download/v${version}/Simplenote-linux-${version}-x86_64.AppImage";
> +    sha512 = "4aTMCbnURlJqgZqSqU/b3HTaWDp3FzFhWcES1ANxElNumfUs7IBdCGroyiumBUbQQb+4NG+Yj0kCKuVBjVXZXQ==";

We should use the `sha256-HASH` or `sha512-HASH` format for the hash.
