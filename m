From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Notesnook v3.0.8 -> v3.0.13
Date: Sat, 27 Jul 2024 17:58:00 +0000
Message-ID: <330464.rc1693997659@nixpkgs.nixlore.dev>
In-Reply-To: <330464.patch.0b36a25408fa@nixpkgs.nixlore.dev>
References: <330464@nixpkgs.nixlore.dev> <330464.patch.0b36a25408fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330464#discussion_r1693997659
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notesnook/default.nix b/pkgs/applications/misc/notesnook/default.nix
> @@ -1,12 +1,17 @@
> [...]
>    inherit (stdenv.hostPlatform) system;
>    throwSystem = throw "Unsupported system: ${system}";
>  
> +  pname = "notesnook";
> +  version = {
> +    x86_64-linux = "3.0.13";
> +    x86_64-darwin = "3.0.8";
> +    aarch64-darwin = "3.0.8";

Why `x86_64-linux` only but not the others?
