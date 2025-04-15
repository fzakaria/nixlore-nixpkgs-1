From: "ilyist" <ilyist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight: 1.3.9 -> 1.3.14; moonlight: improved stuff and fixed updating
Date: Tue, 15 Apr 2025 02:07:51 +0000
Message-ID: <389945.rc2043353727@nixpkgs.nixlore.dev>
In-Reply-To: <389945.rc2042917661@nixpkgs.nixlore.dev>
References: <389945@nixpkgs.nixlore.dev> <389945.rc2042917661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389945#discussion_r2043353727
X-GitHub-Login: ilyist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
> @@ -1,34 +1,43 @@
> [...]
> +    hash = "sha256-4847SrchEPDB9CEZME64E41adIygA/pkoQyRGXNymq0=";
>    };
>  
> -  nativeBuildInputs = [
> -    nodejs
> -    pnpm_9.configHook
> -  ];
> +  nativeBuildInputs = [ pnpm_10.configHook ];

Weird works without it for me. Oh well, adding it is probably better just to be safe. 

Should I squash the commit?
