From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/rl2511: update allowVariants entry
Date: Fri, 23 May 2025 14:06:54 +0000
Message-ID: <409484.rc2104676343@nixpkgs.nixlore.dev>
In-Reply-To: <409484.patch.b3600d5452c5@nixpkgs.nixlore.dev>
References: <409484@nixpkgs.nixlore.dev> <409484.patch.b3600d5452c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409484#discussion_r2104676343
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -3,7 +3,7 @@
>  ## Highlights {#sec-nixpkgs-release-25.11-highlights}
> 
> -- Added `allowVariants` to gate availability of package sets like `pkgsLLVM`, `pkgsMusl`, `pkgsZig`, etc.
> +- Added `allowVariants` to gate availability of package sets like `pkgsLLVM`, `pkgsMusl`, `pkgsZig`, etc. This option will be removed in a future release.

Maybe we should make this sentence less confusing, like why we added it, how this might affect usage, and why it might be removed in the future
