From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-react: init at 0.15.0
Date: Thu, 05 Dec 2024 12:30:30 +0000
Message-ID: <361483.rc1871298725@nixpkgs.nixlore.dev>
In-Reply-To: <361483.rc1869875719@nixpkgs.nixlore.dev>
References: <361483@nixpkgs.nixlore.dev> <361483.rc1869875719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361483#discussion_r1871298725
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-react/ppx.nix b/pkgs/development/ocaml-modules/reason-react/ppx.nix
> @@ -0,0 +1,35 @@
> [...]
> +    maintainers = [
> +      lib.maintainers.vog
> +    ];
> +  };
> +}
> +// {
> +  inherit minimalOCamlVersion;
> +}

@vbgl @ulrikstrid Neither is actually needed (see my comment above), so I'll just leave that out.
