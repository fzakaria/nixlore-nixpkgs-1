From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Wed, 02 Oct 2024 20:58:38 +0000
Message-ID: <345996.rc1785243455@nixpkgs.nixlore.dev>
In-Reply-To: <345996.r2344095257@nixpkgs.nixlore.dev>
References: <345996@nixpkgs.nixlore.dev> <345996.r2344095257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345996#discussion_r1785243455
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "f539a47dabe6fd614179ee7df12d596bdab1dff9";
> +    sha256 = "sha256-wXhy+5YmZRaUUaZKnuRIfsOdHsPBQq2ewdMFDS2uRsw=";
> +  }) { };
> +in
> +vgpkgs.python2Packages.buildPythonPackage rec {
> +  pname = "vanguards";
> +  version = "0.3.1";
> +  meta = {

Conventionally meta appears as the last attribute
