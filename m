From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Thu, 31 Oct 2024 14:54:17 +0000
Message-ID: <352330.rc1824618868@nixpkgs.nixlore.dev>
In-Reply-To: <352330.rc1824222891@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev> <352330.rc1824222891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#discussion_r1824618868
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  version = "1.8.0";
> +  src = fetchFromGitHub {
> +    owner = "mstoeckl";
> +    repo = "swaylock-plugin";
> +    rev = "refs/tags/v${final.version}";
> +    hash = "sha256-Kd6Gqs+YnQu3qKfEeqW5CG38bU2gH2hqjoFEojWa8a4=";
> +  };
> +  pname = "swaylock-plugin";

>  Then please follow best practices and patterns including the usual order of elements especially pname and version to ease the burden on current and future review and maintenance.
Thanks.

~Could you point me to a place documenting this particular pname <-> version best practice ordering?~

Edit: irrelevant, no need to argue, I'll manually fix that.
