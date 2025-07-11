From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Fri, 11 Jul 2025 08:49:22 +0000
Message-ID: <424105.rc2200106484@nixpkgs.nixlore.dev>
In-Reply-To: <424105.rc2200102186@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev> <424105.rc2200102186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#discussion_r2200106484
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin/default.nix b/pkgs/development/compilers/temurin/default.nix
> @@ -0,0 +1,445 @@
> [...]
> +          else
> +            "macosx-x86_64-server-release";
> +        aarch64-darwin =
> +          if featureVersion == "11" then
> +            "macosx-aarch64-normal-server-release"
> +          else
> +            "macosx-aarch64-server-release";
> +      };

I think it's not bad at first look.
