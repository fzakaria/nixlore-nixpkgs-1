From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2025.1.4
Date: Sat, 01 Feb 2025 20:53:41 +0000
Message-ID: <378350.rc1938343772@nixpkgs.nixlore.dev>
In-Reply-To: <378350.patch.eb1be194c333@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev> <378350.patch.eb1be194c333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350#discussion_r1938343772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmaddy-markdown/package.nix b/pkgs/by-name/li/libmaddy-markdown/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "C++ Markdown to HTML header-only parser library";
> +    homepage = "https://github.com/progsource/maddy";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

This must be set
