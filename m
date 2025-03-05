From: "Anton-4" <Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Wed, 05 Mar 2025 18:39:25 +0000
Message-ID: <387308.rc1981959822@nixpkgs.nixlore.dev>
In-Reply-To: <387308.rc1981831313@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.rc1981831313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r1981959822
X-GitHub-Login: Anton-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libffi
> +    libxml2
> +    llvmPackages.clang
> +    llvmPackages.llvm.dev
> +    makeWrapper # necessary for wrapProgram in postInstall

I didn't know about `makeBinaryWrapper`, I'll use that :)
