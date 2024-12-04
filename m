From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Wed, 04 Dec 2024 14:11:22 +0000
Message-ID: <359718.rc1869606239@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.0fa0dfe69b29@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.0fa0dfe69b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1869606239
X-GitHub-Login: natsukium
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

What is the difference with propagates (line 12)?
