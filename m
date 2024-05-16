From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eepers: init at 1.3
Date: Thu, 16 May 2024 12:35:06 +0000
Message-ID: <304221.rc1603263860@nixpkgs.nixlore.dev>
In-Reply-To: <304221.rc1574954074@nixpkgs.nixlore.dev>
References: <304221@nixpkgs.nixlore.dev> <304221.rc1574954074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304221#discussion_r1603263860
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ee/eepers/package.nix b/pkgs/by-name/ee/eepers/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      -gnat2012 \
> +      -o eepers-linux eepers.adb \
> +      -bargs \
> +      -largs -lraylib -lm \
> +      -pthread
> +
> +    runHook postBuild
> +  '';

Well that resolved in this case
