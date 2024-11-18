From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] envision: autopatchelf after build
Date: Mon, 18 Nov 2024 23:22:28 +0000
Message-ID: <337340.rc1847424929@nixpkgs.nixlore.dev>
In-Reply-To: <337340.rc1838691103@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev> <337340.rc1838691103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340#discussion_r1847424929
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
> @@ -1,45 +1,36 @@
>  {
> +  lib,

Would you mind fixing the formatting. I can also do it myself if you prefer.
