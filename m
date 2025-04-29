From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Tue, 29 Apr 2025 23:38:47 +0000
Message-ID: <401798.rc2067589301@nixpkgs.nixlore.dev>
In-Reply-To: <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2067589301
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,576 @@
> [...]
> +          {
> +            COLLABORATION_LOGGING = true;
> +          }
> +        '';
> +        description = ''
> +          Configuration options of collaboration server.
> +
> +          See https://github.com/suitenumerique/docs/blob/v${cfg.collaborationServer.package.version}/docs/env.md

According to https://github.com/suitenumerique/docs/blob/main/docs/env.md#impress-backend-container these variables are only useful for the backend container.

What is the correct documentation for this and can we default to a unix socket bind here as well?
