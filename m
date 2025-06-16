From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea-mcp-server: init at 0.2.0 and add conneroisu as maintainer
Date: Mon, 16 Jun 2025 14:26:47 +0000
Message-ID: <414358.rc2150152782@nixpkgs.nixlore.dev>
In-Reply-To: <414358.patch.a36484e29790@nixpkgs.nixlore.dev>
References: <414358@nixpkgs.nixlore.dev> <414358.patch.a36484e29790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414358#discussion_r2150152782
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-mcp-server/package.nix b/pkgs/by-name/gi/gitea-mcp-server/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  inherit (versionJSON) version;
> +
> +  src = fetchFromGitea {
> +    domain = "gitea.com";
> +    owner = "gitea";
> +    repo = "gitea-mcp";
> +    tag = "v${versionJSON.version}";
> +    inherit (versionJSON) hash;

hash  = "sha256-ZUnpE25XIYzSwdEilzXnhqGR676iBQcR2yiT3jhJApc=";
