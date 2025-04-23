From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwertone: init at 0.5.0
Date: Wed, 23 Apr 2025 07:31:33 +0000
Message-ID: <388974.rc2055430453@nixpkgs.nixlore.dev>
In-Reply-To: <388974.rc2055420126@nixpkgs.nixlore.dev>
References: <388974@nixpkgs.nixlore.dev> <388974.rc2055420126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388974#discussion_r2055430453
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwertone/package.nix b/pkgs/by-name/qw/qwertone/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "qwertone";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.com";
> +    owner = "azymohliad";
> +    repo = "qwertone";
> +    tag = "v${version}";

If this really useful? When overriding the version, the whole src and cargoDeps need to be overrided.
