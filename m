From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-agent: remove
Date: Wed, 02 Apr 2025 20:45:42 +0000
Message-ID: <395514.rc2025571343@nixpkgs.nixlore.dev>
In-Reply-To: <395514.rc2025164940@nixpkgs.nixlore.dev>
References: <395514@nixpkgs.nixlore.dev> <395514.rc2025164940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395514#discussion_r2025571343
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -25,6 +25,9 @@
>  
>  - The default PHP version has been updated to 8.4.
>  
> +- Grafana Agent, both the package as well as the NixOS module have been removed, as they're incompatible with the remaining Go compilers available in nixpkgs and will also become EOL during the 25.05 lifecycle.

Done (and moved it to the "Backward Incompatibilities" section.
