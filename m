From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 01 May 2025 14:16:37 +0000
Message-ID: <374302.rc2070321777@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2070261046@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2070261046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2070321777
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vala-panel-appmenu";
> +  version = "25.04";
> +
> +  src = fetchFromGitLab {
> +    owner = "vala-panel-project";
> +    repo = "vala-panel-appmenu";
> +    tag = finalAttrs.version;

Oh, I'm sorry, I got confused for a second. Someone once reviewed me also with this suggestion so I guess I copied that. You are right.
