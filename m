From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Mon, 07 Oct 2024 17:28:12 +0000
Message-ID: <332341.rc1790617183@nixpkgs.nixlore.dev>
In-Reply-To: <332341.patch.c5f5cc355f8b@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev> <332341.patch.c5f5cc355f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#discussion_r1790617183
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antora-ui-default/package.nix b/pkgs/by-name/an/antora-ui-default/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    '';
> +
> +    maintainers = [ lib.maintainers.naho ];
> +    platforms = lib.platforms.all;
> +  };
> +
> +  phases = [ "installPhase" ];
> +  pname = srcFetchFromGitLab.repo;

No need to indirect here. Just write out the name. https://github.com/NixOS/nixpkgs/issues/277994
