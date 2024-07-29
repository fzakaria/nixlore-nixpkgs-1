From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Notesnook v3.0.8 -> v3.0.13
Date: Mon, 29 Jul 2024 17:55:59 +0000
Message-ID: <330464.rc1695645385@nixpkgs.nixlore.dev>
In-Reply-To: <330464.rc1695366792@nixpkgs.nixlore.dev>
References: <330464@nixpkgs.nixlore.dev> <330464.rc1695366792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330464#discussion_r1695645385
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notesnook/default.nix b/pkgs/applications/misc/notesnook/default.nix
> @@ -1,24 +1,27 @@
> [...]
> -
>    inherit (stdenv.hostPlatform) system;
>    throwSystem = throw "Unsupported system: ${system}";
>  
> +  pname = "notesnook";
> +  version = "3.0.13";
> +
> +

That's better but you also need to remove descriptions of squashed commits.
