From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stack-client: init at 5.3.1
Date: Sat, 15 Feb 2025 22:17:38 +0000
Message-ID: <381552.rc1957200725@nixpkgs.nixlore.dev>
In-Reply-To: <381552.r2619502648@nixpkgs.nixlore.dev>
References: <381552@nixpkgs.nixlore.dev> <381552.r2619502648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381552#discussion_r1957200725
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
> @@ -42,12 +42,12 @@ in
> [...]
> -  version = "4.0.5";
> +  version = "4.0.6";
>  
>    # when updating, consider bumping elixir version in all-packages.nix
>    src = fetchurl {
>      url = "https://github.com/rabbitmq/rabbitmq-server/releases/download/v${version}/${pname}-${version}.tar.xz";
> -    hash = "sha256-Jn6DvSvegezhq+zjZbUdHR/b6Kgg+QqZwDDrxu21+0g=";
> +    hash = "sha256-JkXBZtOUJXfccYZyryO/fZUKL3jyKLGq2vhpRENeDo4=";

This update needs to go into a separate commit, possibly separate PR - seems unrelated here.
