From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preserves-tools: init at 4.992.2
Date: Wed, 29 Nov 2023 01:20:00 +0000
Message-ID: <270150.rc1408602125@nixpkgs.nixlore.dev>
In-Reply-To: <270150.rc1406714405@nixpkgs.nixlore.dev>
References: <270150@nixpkgs.nixlore.dev> <270150.rc1406714405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270150#discussion_r1408602125
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/preserves-tools/package.nix b/pkgs/by-name/pr/preserves-tools/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "sha256-1IX6jTAH6qWE8X7YtIka5Z4y70obiVotOXzRnu+Z6a0=";
> +  };
> +
> +  cargoHash = "sha256-D/ZCKRqZtPoCJ9t+5+q1Zm79z3K6Rew4eyuyDiGVGUs=";
> +
> +  meta = {
> +    description =
> +      "Command-line utilities for working with Preserves documents.";

Can see my comment was marked as spam? But nevertheless, my point is that the punctuation at the end of the description should be removed to adhere to [this.](https://github.com/NixOS/nixpkgs/blob/3f83e9f16dcb04116e1564b1928e12252e0c1c8e/doc/stdenv/meta.chapter.md#description-var-meta-description)
