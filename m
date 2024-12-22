From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Sun, 22 Dec 2024 19:30:34 +0000
Message-ID: <309327.rc1895033389@nixpkgs.nixlore.dev>
In-Reply-To: <309327.rc1895029475@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.rc1895029475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1895033389
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +    hash = "sha256-UPAn9Rbm2IlxMJ/O69WXHugIc+22w+B5i6iLkCcsfQ8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    libarchive # To create the .love file (zip format).
> +  ];
> +
> +  nugetDeps = ./deps.nix;

I think it should work by first changing this line to `nugetDeps = ./deps.json;` and then running the update script.
