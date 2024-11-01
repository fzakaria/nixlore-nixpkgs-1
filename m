From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-blueprint: init at 0.8.1
Date: Fri, 01 Nov 2024 04:41:52 +0000
Message-ID: <352704.rc1825421466@nixpkgs.nixlore.dev>
In-Reply-To: <352704.rc1825421046@nixpkgs.nixlore.dev>
References: <352704@nixpkgs.nixlore.dev> <352704.rc1825421046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352704#discussion_r1825421466
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-blueprint/package.nix b/pkgs/by-name/go/go-blueprint/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "Melkeydev";
> +    repo = "go-blueprint";
> +    rev = "v${version}";
> +    hash = "sha256-lIx95DY8UpxTW5Zra0APseuXdknsdZAohiGFdwkHE4s=";
> +  };
> +
> +  vendorHash = "sha256-WBzToupC1/O70OYHbKk7S73OEe7XRLAAbY5NoLL7xvw=";
> +

Also it's highly recommended to add https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook, if possible.
