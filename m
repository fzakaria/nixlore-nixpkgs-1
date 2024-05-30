From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marknote: init at 1.2.1
Date: Thu, 30 May 2024 13:31:50 +0000
Message-ID: <315888.rc1620726521@nixpkgs.nixlore.dev>
In-Reply-To: <315888.rc1620692221@nixpkgs.nixlore.dev>
References: <315888@nixpkgs.nixlore.dev> <315888.rc1620692221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315888#discussion_r1620726521
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/marknote/default.nix b/pkgs/kde/misc/marknote/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://kde/stable/marknote/marknote-${version}.tar.xz";
> +    hash = "sha256-HzImkm8l8Rqiuyq2QezfdqJ1hxIdLZhiIGVM9xzpyaA=";
> +  };
> +
> +  extraNativeBuildInputs = [
> +    extra-cmake-modules

true. fixed. thx.
