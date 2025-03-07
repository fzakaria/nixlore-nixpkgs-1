From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ory-hydra: init at 2.3.0
Date: Fri, 07 Mar 2025 16:37:05 +0000
Message-ID: <387533.rc1985371086@nixpkgs.nixlore.dev>
In-Reply-To: <387533.rc1983095489@nixpkgs.nixlore.dev>
References: <387533@nixpkgs.nixlore.dev> <387533.rc1983095489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387533#discussion_r1985371086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildGoModule rec {
> +  pname = "ory-hydra";
> +  version = "2.3.0";
> +  commit = "ee8c339ddada3a42529c0416897abc32bad03bbb";
> +  src = fetchFromGitHub {
> +    owner = "ory";
> +    repo = "hydra";
> +    rev = "v${version}";

What is the error you get?

rev is not required. ref allows any reference to be used like main or master and we could use refs/tags/vX.X.X or simply the shortcut tag for it.
