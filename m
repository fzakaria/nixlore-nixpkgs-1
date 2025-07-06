From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.fastdotcom: init at 0.0.6
Date: Sun, 06 Jul 2025 01:54:06 +0000
Message-ID: <422613.rc2187887943@nixpkgs.nixlore.dev>
In-Reply-To: <422613.rc2187819516@nixpkgs.nixlore.dev>
References: <422613@nixpkgs.nixlore.dev> <422613.rc2187819516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422613#discussion_r2187887943
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastdotcom/default.nix b/pkgs/development/python-modules/fastdotcom/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "fastdotcom";
> +    inherit version;
> +    hash = "sha256-DAj5Bp8Vlg/NQSnz0yF/nHlIO7kStHlBABwvTWHVsIo=";
> +  };
> +
> +  propagatedBuildInputs = [

Thanks for the hints. It's been a while since my last Python package contribution.
