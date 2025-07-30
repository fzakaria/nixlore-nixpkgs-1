From: "tobifroe" <tobifroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gefyra: init at 2.3.1
Date: Wed, 30 Jul 2025 14:54:51 +0000
Message-ID: <400103.rc2242995701@nixpkgs.nixlore.dev>
In-Reply-To: <400103.rc2242434826@nixpkgs.nixlore.dev>
References: <400103@nixpkgs.nixlore.dev> <400103.rc2242434826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400103#discussion_r2242995701
X-GitHub-Login: tobifroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gefyra/package.nix b/pkgs/by-name/ge/gefyra/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +        lib.makeBinPath [
> +          docker
> +          kubectl
> +        ]
> +      }
> +    runHook postInstall
> +  '';
> +

Done
