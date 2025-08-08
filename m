From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Fri, 08 Aug 2025 14:20:35 +0000
Message-ID: <422076.rc2263128992@nixpkgs.nixlore.dev>
In-Reply-To: <422076.rc2203035394@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.rc2203035394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2263128992
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -96,6 +96,9 @@
>  
>  - `services.clamsmtp` is unmaintained and was removed from Nixpkgs.
>  
> +- The option `security.acme.preliminarySelfsigned` has been removed to support a more streamlined
> +  ACME unit dependency configuration.

Is this better now? I've also added a section to the docs for the dependency recommendations.
