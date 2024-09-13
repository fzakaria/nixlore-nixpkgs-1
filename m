From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgdboop: init at 1.2.8
Date: Fri, 13 Sep 2024 20:36:59 +0000
Message-ID: <341468.rc1759474063@nixpkgs.nixlore.dev>
In-Reply-To: <341468@nixpkgs.nixlore.dev>
References: <341468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341468#discussion_r1759474063
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cd/package.nix b/pkgs/by-name/cd/cd/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  gtk3,
> +  fontconfig,
> +  ftgl,
> +  libGLU,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cd";

What about "canvasdraw"? "cd" is too confusing name.
