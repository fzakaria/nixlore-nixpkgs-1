From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ws-protocol: init at 1.4.0
Date: Sat, 26 Apr 2025 01:11:30 +0000
Message-ID: <393027.rc2061091497@nixpkgs.nixlore.dev>
In-Reply-To: <393027.patch.e197d380de40@nixpkgs.nixlore.dev>
References: <393027@nixpkgs.nixlore.dev> <393027.patch.e197d380de40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393027#discussion_r2061091497
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/ws-protocol/package.nix b/pkgs/by-name/ws/ws-protocol/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    else()
> +      set(PACKAGE_VERSION_COMPATIBLE TRUE)
> +      if("\''${PACKAGE_VERSION}" VERSION_EQUAL "\''${PACKAGE_FIND_VERSION}")
> +        set(PACKAGE_VERSION_EXACT TRUE)
> +      endif()
> +    endif()
> +    EOF
> +  '';

Any chance that this can be upstreamed? Adding entirely new files to the derivation output is generally a pretty bad idea.
