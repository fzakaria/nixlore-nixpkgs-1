From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 19:48:26 +0000
Message-ID: <368404.rc1898689959@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898505929@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898505929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898689959
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    pandoc
> +    pkg-config
> +    removeReferencesTo
> +    wrapGAppsHook4
> +    zig_hook
> +  ];
> +
> +  buildInputs = [

That's something you'd add specifically for porting and, unless there's good reason to, I don't see a point in making every input conditional.
