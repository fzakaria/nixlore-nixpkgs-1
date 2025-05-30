From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regrippy: init at 2.0.1
Date: Fri, 30 May 2025 15:42:38 +0000
Message-ID: <412366.rc2116159260@nixpkgs.nixlore.dev>
In-Reply-To: <412366.patch.f76e058136cc@nixpkgs.nixlore.dev>
References: <412366@nixpkgs.nixlore.dev> <412366.patch.f76e058136cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412366#discussion_r2116159260
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regrippy/package.nix b/pkgs/by-name/re/regrippy/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "A modern Python-3-based alternative to RegRipper";
> +    homepage = "https://github.com/airbus-cert/regrippy";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ mikehorn ];
> +    mainProgram = "regrip";

There is no executable called `regrip`, maybe consider:
- set mainProgram to `regrip.py`
- create the `regrip` executable, called `regrip.py` under the hood
