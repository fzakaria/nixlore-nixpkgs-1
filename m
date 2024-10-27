From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Sun, 27 Oct 2024 20:20:35 +0000
Message-ID: <351744.rc1818175098@nixpkgs.nixlore.dev>
In-Reply-To: <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1818175098
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -172,3 +172,34 @@ to the team without an approval by at least one existing member.
> [...]
> +
> +- `foo: 1.2.3 -> 1.2.4` - Assuming this package follows semantic versioning and
> +  none of its dependent packages fail to build because of this change, it can be
> +  safely merged.
> +- `unmaintained-software: drop` - If this PR removes a leaf package or the
> +  removal doesn't otherwise break other packages, it can be merged.
> +- `cool-tool: rename from fancy-tool` - As long as this PR replaces all
> +  references to the old attribute name with the new name, it can be merged.

And maybe adds an alias
