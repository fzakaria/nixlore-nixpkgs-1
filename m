From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbfc-linux: 0.2.7 -> 0.3.15
Date: Sun, 11 May 2025 19:20:01 +0000
Message-ID: <406063.rc2083599566@nixpkgs.nixlore.dev>
In-Reply-To: <406063.patch.4d2bc4bc0edd@nixpkgs.nixlore.dev>
References: <406063@nixpkgs.nixlore.dev> <406063.patch.4d2bc4bc0edd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406063#discussion_r2083599566
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbfc-linux/package.nix b/pkgs/by-name/nb/nbfc-linux/package.nix
> @@ -3,21 +3,24 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [
> -    autoreconfHook
> -  ];
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  buildInputs = [ curl ];

why is this needed in buildInputs?
