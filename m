From: "AJChapman" <AJChapman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Fri, 17 Jan 2025 01:05:12 +0000
Message-ID: <359718.rc1919423002@nixpkgs.nixlore.dev>
In-Reply-To: <359718.rc1869606239@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.rc1869606239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1919423002
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mem0ai/default.nix b/pkgs/development/python-modules/mem0ai/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  qdrant-client,
> +  pydantic,
> +  openai,
> +  posthog,
> +  pytz,
> +  sqlalchemy,
> +
> +  # runtime dependencies

These are things that nixpkgs' runtime checks finds are dependencies, but which mem0 doesn't list as dependencies.
