From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Fri, 17 Jan 2025 23:17:17 +0000
Message-ID: <373494.rc1920863752@nixpkgs.nixlore.dev>
In-Reply-To: <373494.rc1920702869@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev> <373494.rc1920702869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#discussion_r1920863752
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -19,20 +21,34 @@ let
> [...]
>      "x86_64-linux"
>      "aarch64-linux"
> +    "x86_64-darwin"
> +    "aarch64-darwin"
>    ];
>  
> -  src = sources.${stdenvNoCC.hostPlatform.system};
> +  source = sources.${stdenvNoCC.hostPlatform.system};

Lol
