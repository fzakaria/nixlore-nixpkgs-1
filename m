From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Wed, 02 Oct 2024 20:59:30 +0000
Message-ID: <345996.rc1785244205@nixpkgs.nixlore.dev>
In-Reply-To: <345996.r2344095257@nixpkgs.nixlore.dev>
References: <345996@nixpkgs.nixlore.dev> <345996.r2344095257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345996#discussion_r1785244205
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "sha256-wXhy+5YmZRaUUaZKnuRIfsOdHsPBQq2ewdMFDS2uRsw=";
> +  }) { };
> +in
> +vgpkgs.python2Packages.buildPythonPackage rec {
> +  pname = "vanguards";
> +  version = "0.3.1";
> +  meta = {
> +    maintainers = [ "ForgottenBeast" ];

Please add yourself to the maintainers list (before this commit, so rebase), then use lib.maintainers.<your-maintainer-attribute>
