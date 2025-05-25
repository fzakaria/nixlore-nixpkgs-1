From: "p0lyw0lf" <p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gamdl: init at 2.4.2
Date: Sun, 25 May 2025 12:21:17 +0000
Message-ID: <410377.rc2106184618@nixpkgs.nixlore.dev>
In-Reply-To: <410377.patch.8f15d6bf918b@nixpkgs.nixlore.dev>
References: <410377@nixpkgs.nixlore.dev> <410377.patch.8f15d6bf918b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410377#discussion_r2106184618
X-GitHub-Login: p0lyw0lf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymp4/default.nix b/pkgs/development/python-modules/pymp4/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      pname = "construct";
> +      version = "2.8.8";
> +
> +      src = fetchPypi {
> +        inherit pname version;
> +        hash = "sha256-G4S4FH9v0VvPZLc3w+isUQCBGtgMgwy0slRRQFEcQVc=";
> +      };
> +    })

Looks like this is done because the version of `construct` required by the library is locked, likely for stability reasons? Probably good to note this in a comment in case that locked version ever changes.
