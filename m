From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrive: init at 1.6.0
Date: Sun, 07 Jun 2026 12:05:26 +0000
Message-ID: <521762.rc3369302643@nixpkgs.nixlore.dev>
In-Reply-To: <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3369302643
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260607120526.Qt2twi9fgKmjbpSHuc1N5DvTimBcNzjzzsnut3c51TY@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,271 @@
> [...]
> +        buildPhase = ''
> +          dotnet restore
> +        '';
> +      };
> +    }
> +    (finalAttrs: {
> +      pname = "thrive";
> +      version = "1.0.1.1";

1.1.0 was released https://github.com/Revolutionary-Games/Thrive/releases/tag/v1.1.0
