From: "eleloi" <eleloi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Mon, 23 Jun 2025 14:24:53 +0000
Message-ID: <418299.rc2161766734@nixpkgs.nixlore.dev>
In-Reply-To: <418299.patch.b13cf42a6b7c@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev> <418299.patch.b13cf42a6b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#discussion_r2161766734
X-GitHub-Login: eleloi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      fi
> +
> +      runHook postInstall
> +    '';
> +    fixupPhase = ''
> +      find $out -name "*.sh" -delete
> +    '';
> +    outputHash = "sha256-mgJCMs6pfWHB1zsXOyj/KlgRUMkqRV6GXgJSK9o8/X4=";

So the build depends on system? Is there any option to build dependencies non system depending?
