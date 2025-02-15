From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeda: init at 6.5.46
Date: Sat, 15 Feb 2025 20:28:00 +0000
Message-ID: <378880.rc1957186085@nixpkgs.nixlore.dev>
In-Reply-To: <378880@nixpkgs.nixlore.dev>
References: <378880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378880#discussion_r1957186085
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easyeda/package.nix b/pkgs/by-name/ea/easyeda/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    url = "https://image.easyeda.com/files/easyeda-linux-x64-${finalAttrs.version}.zip";
> +    sha256 = "sha256-0aMh8dD3z4A4IA1hlAwz9VeERlRWHe9HV54u7+OyKFM=";
> +    stripRoot = false;
> +  };
> +  propagatedBuildInputs = [ electron ];
> +  buildInputs = [
> +    stdenv.cc.cc
> +    stdenv.cc.cc.lib

Is the C compiler actually used at run‐time?
