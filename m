From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2l: init at 1.3.0
Date: Thu, 09 Nov 2023 16:42:08 +0000
Message-ID: <266457.rc1388273489@nixpkgs.nixlore.dev>
In-Reply-To: <266457.rc1388043302@nixpkgs.nixlore.dev>
References: <266457@nixpkgs.nixlore.dev> <266457.rc1388043302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266457#discussion_r1388273489
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oauth2l/package.nix b/pkgs/by-name/oa/oauth2l/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  # Fix tests by preventing them from writing to /homeless-shelter.
> +  preCheck = "export HOME=$(mktemp -d)";
> +
> +  meta = with lib; {
> +    description = "Oauth2l (\"oauth tool\") is a simple CLI for interacting with Google API authentication";

Thank you for the review, I've made the change.
