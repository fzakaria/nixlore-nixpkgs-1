From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 08:54:36 +0000
Message-ID: <417435.rc2171294606@nixpkgs.nixlore.dev>
In-Reply-To: <417435.rc2170432877@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.rc2170432877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2171294606
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  passthru = {
> +    # updateScript = nix-update-script {
> +    #   extraArgs = [
> +    #     "--version=branch=main"
> +    #     "--test"
> +    #   ];
> +    # };
> +  };

It wasn't grabbing HEAD, and the last actual tagged release is from 2023, so that's what it would grab.
