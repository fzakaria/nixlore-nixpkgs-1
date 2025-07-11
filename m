From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Fri, 11 Jul 2025 08:51:30 +0000
Message-ID: <424105.rc2200110535@nixpkgs.nixlore.dev>
In-Reply-To: <424105.rc2200102186@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev> <424105.rc2200102186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#discussion_r2200110535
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

But i prefer explicit version.
Because is also more readable.
