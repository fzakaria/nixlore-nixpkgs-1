From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sun, 17 Mar 2024 02:06:42 +0000
Message-ID: <296321.rc1527397125@nixpkgs.nixlore.dev>
In-Reply-To: <296321.patch.25af398f885b@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.patch.25af398f885b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527397125
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix
> @@ -1,114 +1,140 @@
> [...]
> +      rev = "OpenDirectory-${finalAttrs.version}";
> +      hash = "sha256-6fSl8PasCZSBfe0ftaePcBuSEO3syb6kK+mfDI6iR7A=";
> +    };
> +
> +    dontConfigure = true;
> +    dontBuild = true;
> +
> +    installPhase = ''

runHook pre/postInstall
