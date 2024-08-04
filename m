From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Sun, 04 Aug 2024 22:27:34 +0000
Message-ID: <332341.rc1703407073@nixpkgs.nixlore.dev>
In-Reply-To: <332341.patch.6248c46b275c@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev> <332341.patch.6248c46b275c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#discussion_r1703407073
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antora-lunr-extension/package.nix b/pkgs/by-name/an/antora-lunr-extension/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  # Ensure tests pass.
> +  postPatch =
> +    let
> +      path = {
> +        git = lib.getExe gitMinimal;
> +        yq = lib.getExe yq;
> +      };

Is this the idiomatic pattern for extending `$PATH` in `postPatch`?
