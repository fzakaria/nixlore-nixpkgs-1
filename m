From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdt-client: init at 2.0.112
Date: Fri, 23 May 2025 06:12:10 +0000
Message-ID: <409140.rc2103875240@nixpkgs.nixlore.dev>
In-Reply-To: <409140@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140#discussion_r2103875240
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -21,6 +21,8 @@
> 
> +- Added [rdt-client](https://github.com/rdt-client/rdt-client) package at version `2.0.211`.
> +

We don't need entries for new packages in the release notes. This just applies to new NixOS modules, not to packages.
