From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/rl2511: update allowVariants entry
Date: Fri, 23 May 2025 20:02:14 +0000
Message-ID: <409484.rc2105342203@nixpkgs.nixlore.dev>
In-Reply-To: <409484.rc2104676343@nixpkgs.nixlore.dev>
References: <409484@nixpkgs.nixlore.dev> <409484.rc2104676343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409484#discussion_r2105342203
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -3,7 +3,7 @@
>  ## Highlights {#sec-nixpkgs-release-25.11-highlights}
> 
> -- Added `allowVariants` to gate availability of package sets like `pkgsLLVM`, `pkgsMusl`, `pkgsZig`, etc.
> +- Added `allowVariants` to gate availability of package sets like `pkgsLLVM`, `pkgsMusl`, `pkgsZig`, etc. This option will be removed in a future release.

Alright, will clean it up when we move it to 24.11 since @Ericson2314 suggested that.
